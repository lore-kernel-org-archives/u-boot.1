Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51F57606A31D
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 09:02:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=y5RG9dzC;
	dkim=pass (2048-bit key, unprotected) header.d=iopsys.eu header.i=@iopsys.eu header.a=rsa-sha256 header.s=selector1 header.b=5PshfS7E
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 29B2580D34;
	Tue,  8 Dec 2026 09:02:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2p7_e9m9UXDN; Tue,  8 Dec 2026 09:02:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 793FE80D36
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796720555;
	b=HReTkBm1x6XxHnvUCePqfZYZZ9Q19bzp4PyfY2SjyieLW/O1ZwoZmZDRxd88LwKfFzD9
	 qxxa1SvebQsaiK9bia3w7Rru037iN4ie1o2z+i8sRW82M6XrZ22vP5K0H5uaL0dnbXYXf
	 ZjUagCVYpTX/iXqlSIeLhedfH+xi2pJBAijXBaRy26dHc6MZO7kUr8qodrYdvrptttRIe
	 Rh8SDQ5IrC5kDVLzQs7yJic/COZO1aNz9ekBaNBgeHg9zO4Q6JshRXs3RvHMToRpBnaO6
	 vo35GcBvr6Oml5yjAi/TKE8dOAe5NVxVWtxcYJgKWKzd3SFEChnynK3JMRG4qOoh1Yg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796720555;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:
	 MIME-Version:X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:
	 client-request-id:request-id:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=41Xhq+A4I+Cxz51xEaANaVjubuvIz9zUl+e53dl04fs=;
	b=r8llbE7YvntQkOgIqedPNX/n68zX9Bu19urtavJPNH623IUfwzzCKgMYhsNE0Ee4Sv03
	 VN3d4Fu0iitE+aAmS+Rrh+8zkviTvZYzBwkea/mX3lSlBgx+0y4OwS0V6ME241TRBIW4q
	 hgLp+fol4zlgZpioe1jDOyUDcxkgUfJxDIJ0w0CG4Du6TBFmQ0Y9Ko6a87xb51NHd53zV
	 7kE+XyehqWSF5OWUDMPt+RtsRKE8mU5efhzY5ZzRsDJ2hcT0KhcdcsSS4mlpF7VeOrE82
	 L3CZkb8szqlXq0m+/Ch65a+UM2jMyxHlrtJeWR0kJ+7LCtVB+26I71rH8DPmsVtMtew==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=iopsys.eu;
	dkim=pass header.d=iopsys.eu header.i=@iopsys.eu header.a=rsa-sha256 header.s=selector1 header.b=5PshfS7E;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796720555;
	bh=41Xhq+A4I+Cxz51xEaANaVjubuvIz9zUl+e53dl04fs=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=y5RG9dzCKksrp9jEiWq7CuZk2BxurpSnEsp1VuO9ns4yaU8uoc3IyJil31NvwCnUm
	 niLjIkGmpOC2eEq/paUhpXkbwM6qU2RQxwAuDK0py1y1+jtH2iaGyE02gPsOQNYyfT
	 KKAt4pNdYxBX8jF/KUqAoTo//BvnooWxHg9zNvW3HOVXCQ5y+g0Ch44A65em34VpSH
	 1Fec3nrlVBNaFWPIteMVsp9Qo7Day0b6gykAUA/8VdARlhp0D4trSSvJvsrxla/0ku
	 KwvwndWUBPrm3VJMaqAhtk9r1eAxIKUhIuL1CD5uklWdBrAUN38poZ20niATzwM2p9
	 pZLIjQhyXianw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 793FE80D36;
	Tue,  8 Dec 2026 09:02:35 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id B26B318CD
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 09:00:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 986FC80DA8
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 09:00:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0D8oYT1F42LV for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 09:00:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 124B280DCC
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c207::3"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c207::3;
 helo=mrwpr03cu001.outbound.protection.outlook.com;
 envelope-from=mikhail.kshevetskiy@genexis.eu; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=iopsys.eu
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=iopsys.eu header.i=@iopsys.eu header.a=rsa-sha256
 header.s=selector1 header.b=5PshfS7E
Received: from MRWPR03CU001.outbound.protection.outlook.com
 (mail-francesouthazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c207::3])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 124B280DCC
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 09:00:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=iopsys.eu; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=41Xhq+A4I+Cxz51xEaANaVjubuvIz9zUl+e53dl04fs=;
 b=5PshfS7EDUPDrvfo9X0FsPlDMLXCb+XmHvAgqYgvK0pKs4ZwhBoKn6Ab+/noHOtu5d+rG1D9w1xeZjkC4nHPWoHNfFUODv2iuk6hbPqm7iNM8W6JGZx36vy72PReNgJ2EzAGOaMxvCdEI0XvAGhpAm4YN7P8nxevxrQRUUMRkRUKVhZYjJGF7qRPa2aiHzqpMgnYn+PvMjbUhdyu44kKALKrV4SneuLvYQfLIbXHUf3TOQbb4u37gW6ZysV+WgNfx0rT0tF7YkbOevn3Hdxm3xlEH+ZWhQeAVdL7RiVvCVX51oVZHaQiPm4IGjVPnOCtVkBYmae/4yeGOI29w6NbmA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=iopsys.eu;
Received: from DU2PR08MB10037.eurprd08.prod.outlook.com (2603:10a6:10:49a::20)
 by DU0PR08MB9581.eurprd08.prod.outlook.com with HTTP via P2P;
 Tue, 8 Dec 2026 09:00:24 +0000
Received: from DU2PR08MB10037.eurprd08.prod.outlook.com
 ([fe80::3c7:6d2e:8afe:e4dc]) by DU2PR08MB10037.eurprd08.prod.outlook.com
 ([fe80::3c7:6d2e:8afe:e4dc%3]) with mapi id 15.21.0709.005; Tue, 8 Dec 2026
 09:00:24 +0000
From: Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>
To: Tom Rini <trini@konsulko.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 hristian Marangi <ansuelsmth@gmail.com>, u-boot@lists.u-boot-project.org
Cc: Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>
Subject: [PATCH 0/4] arm: airoha: an7583: dts and defconfig fixes
Date: Tue,  8 Dec 2026 12:00:08 +0300
Message-ID: <20261208090012.3602409-1-mikhail.kshevetskiy@iopsys.eu>
X-Mailer: git-send-email 2.53.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: ZR2P278CA0041.CHEP278.PROD.OUTLOOK.COM
 (2603:10a6:910:47::10) To DU2PR08MB10037.eurprd08.prod.outlook.com
 (2603:10a6:10:49a::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: DU2PR08MB10037:EE_|DU0PR08MB9581:EE_
X-MS-PublicTrafficType: Email
client-request-id: c1b3c0fe-cbf9-47b8-8c5f-019aa264915e
request-id: b73da2be-0945-44ca-5025-08df5509b15c
X-MS-Office365-Filtering-Correlation-Id: b73da2be-0945-44ca-5025-08df5509b15c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|52116014|376014|366016|23010399003|1800799024|11063799006|18002099003|10067099003|56012099006|261028144727099003|261102123227099003|261021121427099003|261021135927099003|261021123027099003|261026140227099003|261022105027099003|261009223027099003|38350700014;
X-Microsoft-Antispam-Message-Info: 75Gl9ZfIhhHrnKvqGZTS8bDjTV8tNLTy2UVC7fF/MLD35B1z77khJwTn+JTMElJVNlvGzYLFsNyQCao0jG0i2JgXH70VAggAbUqs6HktUT0eez6CkcF8e61KLUkBjT9AfIydN2Ln82sUw7tZPv0+KixqRJ4vxMxXSF58VOKd2PfwhGLGd5FQkQo08JgruubYF+mIljNtI/qBibIMD0vSRoqlcxj8XpBX51fba0triCfIO1PZO4NOVkrSfY3R4Gv/zJVJWesQIU7iB3fOFOOgIopjBhPu2j00D1RrUN1PHKDFZw9xHWYakALSMuc5G3n0lmbtwsmrnYCospzqUanLm6MxzT8zX/rHbcIg2atkznlc7jZCCbR3h088rcOuli0KWP16WBTvuU32nYhIidVk/7pbqBN1RWtbDiECqII2qkAacdLFcGWRinnPY/+hobikOz79EIH+yrPTDnrU5CxILWWgWgLSioBA3/HIYbmXU5Nzzk3U+MaDjcRhXGZcQetj2MNWs9lv82J0sU1bHZ1TyjIOhZGS9s1tcJrIgWiX3SJC+PHD8xNXu+zbI9hRitI63oKNaP0IId8TU4zgj9xIL9Db+77bjNiksjcNoTnUkjVwTV1VoWO9+OZEB0j/XgnqY67LXX4XFZ2H4WL2KUdSeTwKKsfG4qDmezSa5NLLql+1viDS1FfiRKiirQ9TTAZJHgvLpQkNZho23QalgQAuwg==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(52116014)(376014)(366016)(23010399003)(1800799024)(11063799006)(18002099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261021121427099003)(261021135927099003)(261021123027099003)(261026140227099003)(261022105027099003)(261009223027099003)(38350700014);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?nJO32kVY4Cq5Ms1mPmZirRIJCZWK/sM0U/elSPlJfZiWGFlNGwoQT1sirdSK?=
 =?us-ascii?Q?uYZJQkE568YGiELDmtZ/jVrUvueWblImAbwH8qFZaDQjkueKrysX+aVxRWNs?=
 =?us-ascii?Q?jLc7VtHLsyoY+YfXncIov2GxbAQKjCz/vBZ3UyJ26EGKicChs/jzs9lA6029?=
 =?us-ascii?Q?bUeWN0VKw3NurHx3mFXvk6cFstDbYIbUvRe/gwmpzFXHLQphyQlxssfa0a+i?=
 =?us-ascii?Q?HY8Kkc/1UWX+wDNOVoeZ0upWPsZhcNKldiyn4p1FzZGyr2hHw2wp8yWU1HEj?=
 =?us-ascii?Q?HfKB/mKWXO9TVjduQ5FUIqXm8DUDshSiXkRxGEFeH7dsdIqcH///nKVcRDf+?=
 =?us-ascii?Q?YQGzOaZX01gg0n3gm+iE6CJaZmmuji4hgr++u95l77y0Ublhw5XkVyrDJiRV?=
 =?us-ascii?Q?KeZqz1KU7CsUtXuqMcqasZ3xNO6ZmuoRxdou3H0OJEhVNQTqYE8XrrwqtpY3?=
 =?us-ascii?Q?sFSPH1LYHa1lQ9ape+Jzb5E75fb7JP4ZXe1RfdTDOFHC1spd1Y6JbJPbRvNK?=
 =?us-ascii?Q?Jh1tp1FP7ZhKwN4rNtQis9DHWAy826ikBqrYlNXAbnwMA+AiDvSkAwg5nljP?=
 =?us-ascii?Q?XqFTjLGEN7QFXd0OZqbqcc9S2iWjs3jshi0mkIfPXZRTfsJRfqMdwaq0P/HW?=
 =?us-ascii?Q?RfQs84ocR+VIxkMsv7bI+IHmKStW13y2Cji+dRUk7TDP9ifgrrWMEWBYx6oJ?=
 =?us-ascii?Q?sG0x3LOxDPnkKei6jm26uHJZAyw5XvfR7Pmmh5PzP8skhCYMuYFceDcnm35C?=
 =?us-ascii?Q?wDPBDo/NCcmJSE8w4ysXK67+jKM6O/Dsuq/AKtQfkrMmu3NUI9tI+qQm0C7e?=
 =?us-ascii?Q?F5+iaFMhehA2xSTFejS2USq9qq02S1vnQT8VMiNW2dh6Ocu90eNXwNTDw/LR?=
 =?us-ascii?Q?g3IVESCZQZw6eDR/u/8CQMtsQHy7W1y5tTuzi6N4+szsaKmV9Z/ZrNLQeBKP?=
 =?us-ascii?Q?8U+YfjVtVUctBS6o+kly0wXU7fAN0/hwD+rWybFKng5LO9mjzJ+VDHOgeK15?=
 =?us-ascii?Q?KtEitmURu4ZkHjfmPSbCjM6s4jluQeAiD/3HHlMBh6oLQ8igQw5+jmqUz5Dw?=
 =?us-ascii?Q?CLquC1N0nJDgJBkm+MYuJk3AvIjQF5i+DxlLynDzklnkxdQYpohFiGoJSyuV?=
 =?us-ascii?Q?BnBbzkfbS4G0naCF8I6easyeJhswr8L8HYKNBYJa9ZavQwTXTjQ60kgrpzWB?=
 =?us-ascii?Q?+0wstVuZon2LmUeSCf4JAnS3YNHtvlyCNlLFhRFqpZ1okwKgpbBPFodlvRgP?=
 =?us-ascii?Q?7+J60yvhqaw8+ib24tTGnQe0lkoef4l+lvPJwNl/nBN9ZdjkCBMh0x2u9azH?=
 =?us-ascii?Q?+X9haOo1V/Pd3mH7ZIArSPP1MmL/o4mBiH51sAyNZoWxbySJmijRgKMa/IQO?=
 =?us-ascii?Q?gtmVHc+7JxBmAtKT31mNcRNr+c5hclHY9f7RXFf9sJQNMpxg319PKBjHgPxa?=
 =?us-ascii?Q?5Fty3qCW1VNmFS6/PWH3KeFlLkPj5p+5NlE/2US3Fibz3M5O4Y5ZkLqajMHl?=
 =?us-ascii?Q?szWvv0zBiYWv3RhC4HU4EZAfdIEikeV5Bp23rN7nbqD1JdlNCq9BUBeZzwUV?=
 =?us-ascii?Q?AlNSXH0PYMBsk0fdUZvHUeT+qdh/V6gVVYJ+ntdLdPKU4Lop31wLLdCtbplY?=
 =?us-ascii?Q?8WBQ+j+l37qsIwEmVlna4Sk+67CGcqLRVIazEPtIN4Rg8TsbKx+GzTRGrCkR?=
 =?us-ascii?Q?qkeFLqtoRChOtUv+e/18NgxO+Z07/pq6V6Qq804YLFNwfvFfVXHSnlG3rufz?=
 =?us-ascii?Q?CzZJCT5ef5nr0NwVE2yuLdph1TvJjww=3D?=
X-OriginatorOrg: iopsys.eu
X-MS-Exchange-CrossTenant-Network-Message-Id: b73da2be-0945-44ca-5025-08df5509b15c
X-MS-Exchange-CrossTenant-AuthSource: DU2PR08MB10037.eurprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 09:00:23.8039 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8d891be1-7bce-4216-9a99-bee9de02ba58
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: e/wQ+gI1PHy8rtSS9qy1/lXwl2IhfjTgPLK6h5cTnLcm9kkqikslyApqnCS3LxSVx9gLH+ldLcyUNZeRBymc3KwVGyIHIw9JD0iH3lBtA5c=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0PR08MB9581
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This patch series fixes booting of an7583 based boards.
Patches 2 and 3 are necessary, patches 1 and 4 are optional.

Mikhail Kshevetskiy (4):
  configs: airoha: an7583: enable position independent code
  configs: airoha: an7583: disable ENV_IS_IN_MTD to avoid boot panic
  arm: dts: an7583: fix scu node compatible
  arm: dts: an7583: pon/eth pcs nodes should be disabled in the common
    dtsi file

 arch/arm/dts/an7583-evb.dts  | 8 ++++++++
 arch/arm/dts/an7583.dtsi     | 4 +++-
 configs/an7583_evb_defconfig | 2 ++
 3 files changed, 13 insertions(+), 1 deletion(-)

-- 
2.53.0

