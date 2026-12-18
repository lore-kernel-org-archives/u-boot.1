Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14686606A32D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 11:46:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=qArmWFC2;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=ARXwv9SO
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id DC10340C75;
	Fri, 18 Dec 2026 11:46:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id en8pTM06pCrV; Fri, 18 Dec 2026 11:46:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 365D840E93
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797594406;
	b=UTuIdQxuWHtBUHZzEiZP+z1qjEvSqEQTzD55spWOWxKFqUi5F3/NYH2BYVYO2hZbbzrZ
	 jkNJvVpzn0ZkFwSkrE8XK9xew72WUBeXw7HyABdW7sMcgfNN5X1zGUqi17Bu7ykMgIgM8
	 HXV+eY4h80qruCjItWReqlQAFz1gqVpAu59T+9YFDvjPQfAkJMs6WOJutzSo0Ewxh4jaS
	 jlVe09lT2to37jT/oXUZTKVx+Cw4dhy0O1LsyKmiBvo+4r5lZZ4CKP8iNokij3OvOt+JH
	 eSE/XGjaUZfsNBx9TsEjuse+Cdnvmhzo3IgrP/g4vJLxCH+b6X6MvUHvDTh6LXlCyTg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797594406;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:Content-Transfer-Encoding:
	 Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Office365-Filtering-Correlation-Id:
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
	bh=X+wJQi7k9DMyywtKVzVcwHKs5+JifoA/LbtCkEiszc0=;
	b=Ou/5zUOdSzKU8kvPqseCstNVQgWOcjlDfmaohy86A6GXLbMYKZcS+YQ8BAHS26rPePpN
	 DfKLzhgNhjt7j/5KsCse+BACsqDdlLoo0qppb45tZ6ZK0hP2gWcOTXIKpGQMIV6QTrJAn
	 /Y2fh4CAaMRu5HHY6Bsgioq23iTvmIimV8pbDHrNYXkaFf+3DsnWhbAtPUmytHV4wfQrw
	 aF3qqBNLFzF7lUztNXRnCMPJsiH0n6yg+WS3ws5HCRaEs9vMHusj6zuvc0kCKF2FsbB9v
	 DfqXAUQIwF0LB1flexDIO6g9sDzCN6V5ffBoQtbWfzib8LQdkUnyK6NEJOcivXl1w4g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797594406;
	bh=X+wJQi7k9DMyywtKVzVcwHKs5+JifoA/LbtCkEiszc0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=qArmWFC2jmwQUjZ0PjiKYB3nQSWesB/qPUQ+yKC3pIQIs+pFvinVCjWZpCF082HYK
	 TCsfoIyWtPC7mA8RZZ84nNFjqOaU07tBjJlaPZNS6KTQRraK1WnCuU4GLItDuJMCtt
	 FC6ZB4+7/3LOBDoOR2p6GUREM9Fp9vX+up6OWs0mnVZ38flYbdVOmplFOPqM38oGee
	 zfqt48Vh5SLOyeUtaKa72L3ZNgs9bS0wFvqaLs0AP3aDqMyqAQJ6kE39uudIzxoWeA
	 iIZKLb+6Z1yhi/0IgVIF1oIQOvpO1uy83irSetMUy580RwaIvvnhRIuRv3HR7ojtan
	 geTzSMdS9auzw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 365D840E93;
	Fri, 18 Dec 2026 11:46:46 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 9EC26D7
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 11:46:45 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 84D8881E95
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 11:46:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IUhCYEwr71ue for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 11:46:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org CCE3981E92
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c20a::7"
Received-SPF: Permerror (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c20a::7;
 helo=pa4pr04cu001.outbound.protection.outlook.com;
 envelope-from=ye.li@oss.nxp.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com
 header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256
 header.s=selector1-NXP1-onmicrosoft-com header.b=ARXwv9SO
Received: from PA4PR04CU001.outbound.protection.outlook.com
 (mail-francecentralazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c20a::7])
 by smtp1.osuosl.org (Postfix) with ESMTPS id CCE3981E92
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 11:46:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com; 
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=X+wJQi7k9DMyywtKVzVcwHKs5+JifoA/LbtCkEiszc0=;
 b=ARXwv9SOeut4HAGZ/JOOHTwvifyu340iBt6gBxv5aKIWVTgcM9znBvW3blgutwWv9cZS2mZFm/gbIVZUYPcr/UU3g9WmghmFs6KAumLbgqaU+3pG7UwKCrFxYVf6xrm/pjniH+A7qPkWUZka+LXh8+e0yKaqoCih7B37XOBj/c+e9ggmjSJvXQTgOI8zHKigyQ8ukluwTdQJmxoaEZY1gSI37hYrVcHZLAavcURPpfpxIZLwT+DZaOpJ8pw7I58ohXQIXgpDORC8bK037EodUxOFKnCXnVnkydcKgjdHZsF7HLzyNAPMsvncK5wTKAgRecvQNiuDZQSn+ugNyQ/wiQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AM0PR04MB5121.eurprd04.prod.outlook.com (2603:10a6:208:c1::16)
 by GV4PR04MB11354.eurprd04.prod.outlook.com with HTTP via P2P;
 Fri, 18 Dec 2026 11:46:37 +0000
Received: from AM0PR04MB5121.eurprd04.prod.outlook.com
 ([fe80::da59:a278:1b1a:4592]) by AM0PR04MB5121.eurprd04.prod.outlook.com
 ([fe80::da59:a278:1b1a:4592%5]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 11:46:37 +0000
From: ye.li@oss.nxp.com
To: festevam@gmail.com,
	u-boot@lists.u-boot-project.org,
	peng.fan@nxp.com
Cc: uboot-imx@nxp.com,
	alice.guo@nxp.com,
	ye.li@nxp.com
Subject: [PATCH 6/7] arm64: dts: imx952-evk: Set XSPI1 seq index to 0
Date: Fri, 18 Dec 2026 19:51:06 +0800
Message-Id: <20261218115107.3519034-6-ye.li@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261218115107.3519034-1-ye.li@oss.nxp.com>
References: <20261218115107.3519034-1-ye.li@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2PR01CA0038.apcprd01.prod.exchangelabs.com
 (2603:1096:4:193::20) To AM0PR04MB5121.eurprd04.prod.outlook.com
 (2603:10a6:208:c1::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM0PR04MB5121:EE_|GV4PR04MB11354:EE_
X-MS-PublicTrafficType: Email
client-request-id: 66f0f749-b2ee-4fbc-9268-f4db1342d60f
request-id: a374baac-24aa-445b-8c96-08df5cfc92c5
X-MS-Office365-Filtering-Correlation-Id: a374baac-24aa-445b-8c96-08df5cfc92c5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|19092799006|376014|1800799024|23010399003|366016|11063799006|56012099006|22082099003|18002099003|261026121527099003|261021121427099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: s+HGwJmD4L+b24EeWpQbZWU9y2n+snyikEzzAjs9d43eIDeNYexsD7JLjnFFgVAa06QqEvTwqv1QuP99iyDcWhjBDKns5WK3Il/Efysxqijd7oQ1enaXRSmRxeBVc1HdYjpfaWptoLU3v1yKf2yzHkJPTBpZDs/JJmpEhGln9fTLRrjYBWECGB+OP9bP+BsZaZ2nLnemmYKTHGlUqoMsnfLOra0Q1fWnUipJFAls0dLJfsfhEkVYcGPZkgO2UyWA6IVo7CCwB1jawwQiBsm7DSKvBPdufXYKsbd+nggJmw1rigp7baZsperrnaisQnW/apvAPRGjrpQKfs4/SSE9zKMhJrcNrUXG69z/fBwvwM7G3N57CbmiyzHwFEiQO1Hasj4AzG3nm8xc9IinT0Byus5XM581ODixa71Q7i2Gw/BIG9eTTrDhLzBJAXto1v1bDk+OpWnObceLdsW9+/9dVRYkNq8dFyB3JrScNRjKmjiY3V3TYMG7NTAzZ5G2o5Oq4ftlkb4YefZBPaU5H3zjNog0B4hXKLqHyL/dXTiSlX7oGciPG6m5aQdbHyVhzuGuwN8NSDBEje4oGhPq3La6jTO/esO0AgNy+eeybHGqdx5d/3VekW5K5VEnnwdcDtppIFr7bh3rUSlaTsnlYxXjHaHPvg7fglvtFKQxMQ+Wnt8=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(19092799006)(376014)(1800799024)(23010399003)(366016)(11063799006)(56012099006)(22082099003)(18002099003)(261026121527099003)(261021121427099003)(261102123227099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?4oSEooeJhmEH3iULucNWCJS5qTTUi17pAmFj9gspDBvF7IjGd1sSkLjzTuK1?=
 =?us-ascii?Q?K4/QZVwbZRYxI0ctgrdCWjqiXUlTZn5GIBSqg9p8n9aqIhzaK8OSPmVrDH4B?=
 =?us-ascii?Q?Gs3DgXyvZwBzI8e/mRcWB8C6XtCIa+9AUcRpJt15ecrLbl3ItVsJECP761nm?=
 =?us-ascii?Q?h9IfEChy1LzjwYM3Slz/t3Mv9KAPKno5lpra8YwHnsjxQPMB0nbTkxxp64ON?=
 =?us-ascii?Q?ARf4jgyYui9QmHK7h5R2DVuMVDjvE0AyYseL0D25Lz2OkAHLQbFMoUlci8G2?=
 =?us-ascii?Q?iK5BksGuTtua5wNXXMiHWelZc4gjw8NFAgqr8qdE8lCbF/z/R9qIt0KEZKnB?=
 =?us-ascii?Q?K4OGETMvvMG/TDn+8WpgVUEd8lbKSPuD7ZgmCJDTaYwQENCx1JDda1ks3cri?=
 =?us-ascii?Q?0GJyU1WUOb1ScXmoDodaNSgVd9TVyTg40xpwwOw2ym3Sj25LQnF3nSpVAl5W?=
 =?us-ascii?Q?SyszpEhB1JFB10pZJg0CMedqNW7L6q6D6O0g62Rk46nK2Tu/WEgra+c6HDjm?=
 =?us-ascii?Q?5KnLENLuIcSqTH6KEUcL4BFmaP5TiBzyqnb1TVjVuvmEnzGiqglJW/HDnZkF?=
 =?us-ascii?Q?UBDemIvm0HnTzKKInMIakwoITdkfu+GejyTyhUxm7bBsmQZdQmDBAag685Bl?=
 =?us-ascii?Q?Cg2GCVVHgcl6U55eb5YGGOIdoe63ysZLR+Y/iXsAeIva+K9o6P71Rirx+aSW?=
 =?us-ascii?Q?hPU8VgsC+usMAMIc0TOcuxjuOv398fYsOos3wsL8KNE/UD6SQCSRvrOmXXIo?=
 =?us-ascii?Q?LScLA/Zvd0Fc45qiXNkViYiVGJnf+rtoxyTGZTToe289+wOyn8/G9M1Z9H4/?=
 =?us-ascii?Q?IYxhhNO4UZUIuxBOb3TjD10UGddfIxHCMd+uv/Hfwi9LeE28bfAlhiWx3N9c?=
 =?us-ascii?Q?4eGo//eqkmweg6WUUBZr7/VpUDkVqdTLviCCbvNU8sHEB2/VfTxBcS3P++L2?=
 =?us-ascii?Q?ZfFJBDjkhIRHQQuhDVnVONJR5ll1du9mrlzTC/geDMsRhfBCmvyFkuP1hih4?=
 =?us-ascii?Q?ltsGt0jHBMiTe2lmiWf7KmDH28x0N4Fmaq/oMh/3VIjg9BStNdZX3SJkQBXF?=
 =?us-ascii?Q?mO1uZK5Lsr9uDt5Yt7G0Hivybtz5xBp1Z5/B2G/Kpysftsa2+eLNNNSeiRbs?=
 =?us-ascii?Q?loBPDQeRhqDrDjpsk7J7+yeoYL4Js9+cfRBurinAGs907RISNNKSMYx6KcfA?=
 =?us-ascii?Q?mwU01+aqyKWey281tsiq/xXtbpV02++JhkzNZ9DIxwVS+Uo4+iVa1/fJTY+I?=
 =?us-ascii?Q?Fpqk+UDSL6NXWumwSAdiZytqGiRpPMea+9I0WkkfLwBMlaRbn22z5qf85feT?=
 =?us-ascii?Q?9AA/fi8U1PzW8ajHhU3kv+IczLoGwYl7OsQggPhJWYgs0/mIkUwBHGoCe3wg?=
 =?us-ascii?Q?MaaGxhMYRYkXaGEaPsjVPwbMlVliggIJq89yUqOJRSAG944rISI0fAcboO3X?=
 =?us-ascii?Q?ULwfCObTLfKJ7T8dbyqMpjEe6ozLo39igYTOrTZxVoTWAFuRraLRTI1vEC16?=
 =?us-ascii?Q?JgCD0UrqGW65TclP4v/lR1uiIcSZkuMcopdDLV3TC0Iz8hiiQUbbQxXckY1z?=
 =?us-ascii?Q?ufji9JyT9RFGamPmYd9tR5iIOT73pIn2cGSCf7DovWFY5s3lMi82p023vfRj?=
 =?us-ascii?Q?O7TKQF/SUywVnpENg8XwGYD1oYgXNaTJW8Uz+Ln6YSvbM8GoTAogLmv9Tl7v?=
 =?us-ascii?Q?G6ONy4MJj0pPzzmVkpR6NTdfkwAKsi+iaq+mCTmN80bOrBtkdmDsgrnLwT+X?=
 =?us-ascii?Q?NHOS7Mr1hlCw2fbK3th1XiVkO25SQvs=3D?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a374baac-24aa-445b-8c96-08df5cfc92c5
X-MS-Exchange-CrossTenant-AuthSource: AM0PR04MB5121.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 11:46:37.5076 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: eC+174zuY4++mPeJkF9ps8Uw3f3Tb9wnoHH/wD1joY1MsL5xaWdGjWnblGNdOc96gljWZVpg93Xy8y8WOA5JeRcSozs9kv9ZIn32a6GwA8Q=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV4PR04MB11354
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
	DKIM_VALID,DKIM_VALID_EF,FORGED_SPF_HELO,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	T_SPF_PERMERROR,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ye Li <ye.li@nxp.com>

Set alias spi0 for xspi1 node, so fix xspi device seq index to 0.

Signed-off-by: Ye Li <ye.li@nxp.com>
---
 arch/arm/dts/imx952-evk-u-boot.dtsi | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/arch/arm/dts/imx952-evk-u-boot.dtsi b/arch/arm/dts/imx952-evk-u-boot.dtsi
index b872c3a7273..9142205f26b 100644
--- a/arch/arm/dts/imx952-evk-u-boot.dtsi
+++ b/arch/arm/dts/imx952-evk-u-boot.dtsi
@@ -5,6 +5,12 @@
 
 #include "imx952-u-boot.dtsi"
 
+/ {
+	aliases {
+		spi0 = &xspi1;
+	};
+};
+
 &wdog3 {
 	status = "disabled";
 };
-- 
2.34.1

