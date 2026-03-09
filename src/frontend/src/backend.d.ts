import type { Principal } from "@icp-sdk/core/principal";
export interface Some<T> {
    __kind__: "Some";
    value: T;
}
export interface None {
    __kind__: "None";
}
export type Option<T> = Some<T> | None;
export interface EncryptedMessage {
    id: string;
    ciphertext: string;
    timestamp: bigint;
    senderId: string;
}
export type ChatId = string;
export type InviteToken = string;
export interface backendInterface {
    checkInviteToken(inviteToken: InviteToken): Promise<boolean>;
    createChat(username: string): Promise<[ChatId, InviteToken]>;
    getChatInfo(chatId: ChatId, username: string): Promise<{
        participants: Array<string>;
        createdAt: bigint;
        messageCount: bigint;
    }>;
    getMessages(chatId: ChatId, username: string): Promise<Array<EncryptedMessage>>;
    joinChat(inviteToken: InviteToken, username: string): Promise<ChatId>;
    sendMessage(chatId: ChatId, username: string, ciphertext: string): Promise<void>;
}
