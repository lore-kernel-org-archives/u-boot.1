Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3926A606A31D
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 04:35:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=rwTaA5Ka;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=GQcuKZfU
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 112E860A9B;
	Tue,  8 Dec 2026 04:35:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id c-tQl39PImrX; Tue,  8 Dec 2026 04:35:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 376A260A87
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796704558;
	b=cq5rYOniSi23LMVlOFbpLVQjMXVjjFSm8Ywp4zE1ls07LrDe1Duy8aAg9PjmVzH7mkxQ
	 qqkOiV3NT7S5PNKaUoTDnzo45p/UfjTi+tn52nLRmtTFn0jp1M4jP/WgFSoMGxlQPQlYs
	 5TGv6zOvF3MMnJouU8kHMoyeD8VRusvAyr/syF0pUajy0eQo5l4WCIVmRzmzE1ySEOVTU
	 1xwVsT0Zy/t8op3Y134nhWblVZunKq5upPjQDPdrT8oFFYK3+Gmvb5PIHqn9hpnRHKaBb
	 DiI884EqEicBcibkN3+9XBTslJjgVYWiXlsaKJTSNfd+bkHxraPf3XTPgrkikgA9pow==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796704558;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:Content-Transfer-Encoding:
	 Content-Type:X-ClientProxiedBy:X-Microsoft-Original-Message-ID:
	 MIME-Version:X-MS-Exchange-MessageSentRepresentingType:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=7Lw7A4p0MFviTDaS1yY1GXQopdKi29A3bF2gS1E0E+g=;
	b=lSLk/vJNnCJ8SSf3xar2qVHKJ/2FF5ZhmmyPAu10UrSjpPrIuR/EhKarILhcXq1mYK9C
	 4iYna7mg/zoI0efGMqN7pCDngPDbFXSErrIat+XLowL0JJMfm495pUApQoHZlTVitfx1/
	 PeQe2AnervkfjPlXpmxfG/v9aJYnxk2YoTrOWGc10KhxTzun0cDW37pxXC/+Xg1HLvFVC
	 UqQDWg/kqUMaRh23bYa6KKQibCWMJueCCtemwJiekp4EwDOO6RJ2a0Q8G/fiOJiXWz99i
	 AO+WN/d140QvqTk+G4rRHq8hE74w2heZSNey6VKlu02HgELFzq5vGj/fAA5CzeNf26g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796704558;
	bh=7Lw7A4p0MFviTDaS1yY1GXQopdKi29A3bF2gS1E0E+g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=rwTaA5Kaw619P6NcyQJPx3QfJvhcHQ8Ypu1VJ+bSCnWunDFJYj32tvb9MtlLa24DE
	 2saMLLHFaOckCN06BtaoseI7mKFJxk+H7hpMDQmihDlA6qAHGbtH4P2mbeD6lVc6Qh
	 7kq2mYgtnr2A/qIsUiJKNl7NRMuFPvn2iZxLefKH3rDrRRgPg4yi/nUQMAtRZbq9lG
	 0ds3tXCzk5mby0W3DDlPUWoJQ6dttmJnJuazUOLt95YE/FzMAWxfAPigjC6sT3szqo
	 HaBAdmbHGLv88YTpikonMavLMzqOLW2glS9rbDlAggxCxTZHvjOyg13Cf+cn+BfnEn
	 r88YdVzW8WhOA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 376A260A87;
	Tue,  8 Dec 2026 04:35:58 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 425D4325
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 03:52:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 30DD1406CD
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 03:52:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EIJKUa81hInb for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 03:52:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4786C4062C
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:d406::"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:111:f403:d406::;
 helo=os0p286cu011.outbound.protection.outlook.com;
 envelope-from=zhang_jia_ming@outlook.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256
 header.s=selector1 header.b=GQcuKZfU
Received: from OS0P286CU011.outbound.protection.outlook.com
 (mail-japanwestazolkn190100000.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:d406::])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 4786C4062C
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 03:52:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7Lw7A4p0MFviTDaS1yY1GXQopdKi29A3bF2gS1E0E+g=;
 b=GQcuKZfU8hQIYT1cwQacZ30DAGqyhfdf52+Gf8SiwgAkcKc/h0MRidDkYWRZhIL/60ZkB9K1R4GlfNRmKjlEVXhWz1JE9MYo+UYpQY+AMYezjtOGOUCKGa/cdZd9n7chxYq2BucRGmPFlAgwHEKlRXaXs46S8mGEolo4Dr5Phoaipaxe+VE1/o9Qly6X1hVsLkUroyc8Ocv3oV1Mx+TrafGnN9GCvg97EwXIWNBkWflcsWWqlN2WQUjG31zuMj2OLVwqTDltIGF6wymQy7sfiQLdSv5KVlHbdoEHg01uqaWj/L071kOBSe3xMpAvf/SmCG0wG1R1VhYC9BxFqzzo6w==
Received: from TY4PR01MB15777.jpnprd01.prod.outlook.com (2603:1096:405:2bb::8)
 by TY5PR01MB18594.jpnprd01.prod.outlook.com (2603:1096:405:3e4::5)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 03:52:43 +0000
Received: from TY4PR01MB15777.jpnprd01.prod.outlook.com
 ([fe80::b66b:6b47:9347:7b39]) by TY4PR01MB15777.jpnprd01.prod.outlook.com
 ([fe80::b66b:6b47:9347:7b39%6]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 03:52:43 +0000
From: zjm54321 <zhang_jia_ming@outlook.com>
To: u-boot@lists.u-boot-project.org
Cc: Quentin Schulz <u-boot@0leil.net>, Tom Rini <trini@konsulko.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Lukasz Majewski <lukma@nabladev.com>,
 Kever Yang <kever.yang@rock-chips.com>,
 zjm54321 <zhang_jia_ming@outlook.com>
Subject: [PATCH 1/4] clk: rockchip: rk3308: Fix VPLL1 parent rate in
 rk3308_vop_get_clk()
Date: Tue,  8 Dec 2026 03:52:17 +0000
Message-ID: <TY4PR01MB1577751DC354447DE34402D80C9562@TY4PR01MB15777.jpnprd01.prod.outlook.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <TY4PR01MB1577709B08E0BD871323F505BC9562@TY4PR01MB15777.jpnprd01.prod.outlook.com>
References: <TY4PR01MB1577709B08E0BD871323F505BC9562@TY4PR01MB15777.jpnprd01.prod.outlook.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2PR01CA0003.apcprd01.prod.exchangelabs.com
 (2603:1096:4:191::16) To TY4PR01MB15777.jpnprd01.prod.outlook.com
 (2603:1096:405:2bb::8)
X-Microsoft-Original-Message-ID: <20261208035220.476628-2-zhang_jia_ming@outlook.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: TY4PR01MB15777:EE_|TY5PR01MB18594:EE_
X-MS-Office365-Filtering-Correlation-Id: d94814ea-1e9c-40fa-b360-08df54deb62b
X-Microsoft-Antispam: BCL:0;
 ARA:14566002|23021999003|37011999003|24021099003|15080799012|19110799012|8060799015|260925184616899003|25010399006|5072599009|51005399006|40105399003|3412199025|440099028|26104999009|1710799026;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?SyUJLsToaY8S4noHOm/4pyOIp0BD3p92dathtdydlxWLHfdftCNEyJW2b8ML?=
 =?us-ascii?Q?OgThujbVnyGC1zgBz2ZF1doseVPo+u03pXq3dsQTLDhwkUUGOSv6ISgmthDD?=
 =?us-ascii?Q?Bm57NNHVLDrzEm13ZuoBr4uCRz7S9psoF0GxZ/L8fjrBInBmPNT7lSNHdIEQ?=
 =?us-ascii?Q?9gT/RtngclSSPBblEUTOYYqidhqw0L2LLAZ5Q7aEUYz/MexvpZuxJmXnhH60?=
 =?us-ascii?Q?Gx6g9sLsf/nF5gfrKQE0vR6OIOtrw7WrnaBvJKVpYMKDbUBo2Mnsyt/WvRoo?=
 =?us-ascii?Q?ogoRVOMRKSqMHCNkAoJa/hJjNOIqDUftrewquOY9E2FtlN/DUllsoJvEkwd5?=
 =?us-ascii?Q?HEzSMmygVcPbB3EzzLtxYCqBGVmWayVtwFKQjberT2MZ3j4XjpJ4Du/7iygT?=
 =?us-ascii?Q?Qsum3Uj8bsS4WBqljUocFf4T2lt9sMgEK+/ZeH2PFekV1pXJEzV3AtDEWD31?=
 =?us-ascii?Q?omDpIGGROvn6TFDnIKngoxXjx1kOK4gd15bOo7ypcF1DHU9N3InT9xkiGNON?=
 =?us-ascii?Q?jo4ShjSP4nO/2NhwQjKKSbj6A7nQQiOf6wxna8Vb2vtey/qL1tXqEX4jXvvs?=
 =?us-ascii?Q?E5EtLomNbNrnir4d6k7mO18O5/3kNwb3Qsk86JOE5cTT9iMxxgOvgdgxcWUv?=
 =?us-ascii?Q?yG2Iq9AygP5HHyTW/gllc61y5ajmKeatQac/HVq9hpMxAgzD7NTmb09EGbnH?=
 =?us-ascii?Q?1dajq0KgiUoqYOXPnRB+y8e2CvNhrGcG/n12+bVPp6Jgf23Ddyr9+4iflk2S?=
 =?us-ascii?Q?WljXlDMOEk5qlcUISJFD08UPqZbOvcauspM1200QHhmaOE4isZvq1RacAOyf?=
 =?us-ascii?Q?YoWV1lLFOuT8ywLkmjK8o5KrZhXY/boCXxs2E+gDEiDxU9tn25y6pwCqCBXj?=
 =?us-ascii?Q?8BGk9QbhagvBdokLu8EtwlaDAR2ZubZpLDxCFn8GhfLzJRMgWzuRNQ27pCaB?=
 =?us-ascii?Q?p+xevjm4ReC5QkVEMEhe86MIH+v16Va60PgEYw8EwbpAL9roR/ytZUt4EdPo?=
 =?us-ascii?Q?ZiWy?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?/nHRTBjDderSkRg/DrIgToywwblyoKam7on7zf2gtW8xoKDSmSjjPg10OQsT?=
 =?us-ascii?Q?OJIn9HMJeA9pyey3MEuM8CLsezEFwEhrAKmC8hRRZefCOTTowwNMItn/kUk4?=
 =?us-ascii?Q?+isH566mqiNiuMwHIHMAKqto7hbmYjot5rfh7m0vFEVVK8JgfypTNcrFgkCi?=
 =?us-ascii?Q?/3nSwCo7O3RnUY/v+m1w2rnZbojvKKm/VNuFmlB5qOw7t5mxmfUY8hA4brGM?=
 =?us-ascii?Q?AY8z8Dft4F8PZgDHJC5iGJ3UcfIHw74fM3lEsEpyhGoOb0lZO/BZpZ4ByJtU?=
 =?us-ascii?Q?cJ1NN63Edcz+vZZVp+rW4O8AsO6YF2mFa2k/vCVPKcwz/0rtbxbVW31Liwt8?=
 =?us-ascii?Q?0b/u/OdkqRkW59CHLKfZ56LAA6/sCYHAXUxK3/taPtM1muRbj+11LRJOzkLl?=
 =?us-ascii?Q?XnrE+KONLuonXLvWMHUWl8ipluYAUuGWzw4zXs6dH8cmSxXTCzUqHz6vmy+j?=
 =?us-ascii?Q?+gVEoFyN1Q0y0QFO6YW2N1DFe963lafXMeL55FShK/l/OZcJM86jZN72Gj5t?=
 =?us-ascii?Q?1jxysE91Ldjb+3dCNFwHYo7BnW1zx1IBdOTqCEr8JTIjECyiJ/ZjvhnfIrt2?=
 =?us-ascii?Q?KowO+h3goHvHvRUh5btdtmZHG+MffYBjS6aE+cj6kO30c3J1BcVv9k2NgeUN?=
 =?us-ascii?Q?NoUR1JiE8w4zTDoi4f/jqLwghQzVxS0ziYGOLClYUCsUYn4UOL9ADdiTffJj?=
 =?us-ascii?Q?xDteK4K0Hp+XmHKMbcss3yNOeEU4BPZOvpzLLXAv0QW5NaiBtlHGUiGghpxY?=
 =?us-ascii?Q?RC0ZdveryiM5bpLdI32if7l+lWKlgYAKTxiaUwhv4iRw72EBQQ3eQxc6Grgo?=
 =?us-ascii?Q?Sbk00EfP1ts807EWyeXDtzXmbVWrCcsokmaW+3PUmgJbG72tqZitRrPJDLFv?=
 =?us-ascii?Q?U8ysV5zlSagksH9iIsbSmSrkJQ1LGJHMtzCdViux6a9GIFKLwnqkJCDCVcym?=
 =?us-ascii?Q?Jbae1qpYdwCmNXFpL2WB/olpHYbwlSxFt/Vwm9i2cHDrQXRfjTC+WAFCpaMi?=
 =?us-ascii?Q?OKTJChsI3TydY/coprB0VjcuOhlIyM0rCSZNOBxamLDjqMVAJgA3NIqQhW+Z?=
 =?us-ascii?Q?MZkhKoxgg0Rc1DGy/+1/r+yjE8R3MSJbnCX/PmQvl2eQIv1uWemLGLCqszaz?=
 =?us-ascii?Q?emfPcb+3xFBNL5WWb2sKNf2r1FXSnjY5tK9xghy3cIuEaCrMVj2TTs1iNyUo?=
 =?us-ascii?Q?M9bZ+xqYezjO1msIfFd1iSlRhynnw2Fsx8DUmMR1/Ak1IAq/9LC3TTmhY9wq?=
 =?us-ascii?Q?RfHTLPfx3hc/Grcymjj7btJP0tOuaFggQxMGBKxUNkpwfh1GtbOACWSJAYWk?=
 =?us-ascii?Q?tOfcWMJh9q1tx8lhfcOFpFVupZZc7pnP1z/kUyv0sVdUGZKBOVMjJLMu/uBf?=
 =?us-ascii?Q?lDcoAWADMcu4f09oBQEKTOOPJ6kEo1Udp7koeY+BHM5J3rxNeiA2VcCpEB5u?=
 =?us-ascii?Q?lyDy3VIgnnU=3D?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d94814ea-1e9c-40fa-b360-08df54deb62b
X-MS-Exchange-CrossTenant-AuthSource: TY4PR01MB15777.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 03:52:43.0229 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY5PR01MB18594
X-Mailman-Approved-At: Tue, 08 Dec 2026 04:35:49 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In rk3308_vop_get_clk(), the DCLK_VOP_PLL_SEL_VPLL1 case mistakenly
reads priv->vpll0_hz instead of priv->vpll1_hz, causing an incorrect
VOP pixel clock rate to be reported whenever VPLL1 is selected as the
parent PLL.

Use priv->vpll1_hz for DCLK_VOP_PLL_SEL_VPLL1.

Signed-off-by: zjm54321 <zhang_jia_ming@outlook.com>
---
 drivers/clk/rockchip/clk_rk3308.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/clk/rockchip/clk_rk3308.c b/drivers/clk/rockchip/clk_rk3308.c
index 97043b86..e0584cdc 100644
--- a/drivers/clk/rockchip/clk_rk3308.c
+++ b/drivers/clk/rockchip/clk_rk3308.c
@@ -571,7 +571,7 @@ static ulong rk3308_vop_get_clk(struct clk *clk)
 			parent = priv->vpll0_hz;
 			break;
 		case DCLK_VOP_PLL_SEL_VPLL1:
-			parent = priv->vpll0_hz;
+			parent = priv->vpll1_hz;
 			break;
 		default:
 			printf("do not support this vop pll sel\n");
-- 
2.56.1

