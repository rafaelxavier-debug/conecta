import { Check } from 'lucide-react-native';
import React from 'react';
import { StyleSheet, Text, View } from 'react-native';
import { colors, radius, spacing, text } from '../theme';
import type { StepState } from './ProgressSteps';

type Item = {
	title: string;
	time?: string;
	caption?: string;
	state: StepState;
};

// Checklist (Bolt/Polestar): timestamp à esquerda, nó, título/frase real.
// Disciplina do amarelo: só o nó ATUAL é amarelo (anel + pulso); feitos são
// grafite com check cinza; linhas brancas a 12% / 6%.
export function Timeline({ items }: { items: Item[] }) {
	return (
		<View>
			{items.map((item, index) => {
				const last = index === items.length - 1;
				return (
					<View key={item.title} style={styles.row}>
						<Text style={[text.micro, styles.time]}>{item.time ?? ''}</Text>
						<View style={styles.rail}>
							<Node state={item.state} />
							{!last ? (
								<View
									style={[
										styles.line,
										{ backgroundColor: item.state === 'done' ? 'rgba(255,255,255,0.12)' : colors.line1 },
									]}
								/>
							) : null}
						</View>
						<View style={[styles.content, !last && styles.separator]}>
							<Text
								style={[
									text.bodyMedium,
									{ color: colors.text, opacity: item.state === 'upcoming' ? 0.45 : 1 },
								]}
							>
								{item.title}
							</Text>
							{item.caption ? (
								<Text style={[text.caption, { color: colors.text2 }]}>{item.caption}</Text>
							) : null}
						</View>
					</View>
				);
			})}
		</View>
	);
}

function Node({ state }: { state: StepState }) {
	if (state === 'done') {
		return (
			<View style={[styles.node, styles.nodeDone]}>
				<Check color={colors.text2} size={11} strokeWidth={2.5} />
			</View>
		);
	}
	if (state === 'current') return <View style={[styles.node, styles.nodeCurrent]} />;
	return <View style={[styles.node, styles.nodeFuture]} />;
}

const styles = StyleSheet.create({
	row: { flexDirection: 'row', minHeight: 56 },
	time: { width: 48, textAlign: 'right', color: colors.text2, paddingTop: 4, marginRight: spacing.m },
	rail: { width: 18, alignItems: 'center' },
	line: { width: 2, flex: 1, marginVertical: 3 },
	node: { width: 18, height: 18, borderRadius: radius.pill, alignItems: 'center', justifyContent: 'center' },
	nodeDone: { backgroundColor: colors.s4 },
	nodeCurrent: { borderWidth: 2, borderColor: colors.yellow, backgroundColor: 'transparent' },
	nodeFuture: { borderWidth: 2, borderColor: colors.s5, backgroundColor: 'transparent' },
	content: { flex: 1, marginLeft: spacing.m, paddingBottom: spacing.l, gap: 2 },
	separator: { borderBottomWidth: StyleSheet.hairlineWidth, borderBottomColor: colors.line1, marginBottom: spacing.m },
});
