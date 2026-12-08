Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65F11606A338
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 06:14:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=jeQdixPk;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=f9oRxLpl
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 24FF740619;
	Tue,  8 Dec 2026 06:14:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rk_cs3K5-mUN; Tue,  8 Dec 2026 06:14:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4293540674
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796710445;
	b=AnL5+SbhABMI3E7Ji+mG3ZET06a0uGH/ae1tAKpykusmdsPFjPNGcP/u6mhrixU7XpQN
	 iCC/4oNog79Kgw+sJhcA3mv62Pqa1ojT4ajo6REdf7wSDne9sf76FmzKsWD/i7BUeqJig
	 Ov3F4g+bM9ICWliNoMaQAjbQh0h6tyJf3xILMK8n067LOjcwo6UUhYmdLGDRmMCxKmp3C
	 ewbO38EebisKjJPpMqdbbhVu5IWZKdWd7PpFXIqSGnmi1QTw72ZecKYilPyjmgmw/b3Tm
	 FaL//G9LMO6XyK/ZrMLVViDbkjKVaIKnmn3Mu9Gf3AL3KWk1ERlrzZ5H3PAM0JrRFbw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796710445;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-AtpMessageProperties:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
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
	bh=y40HcPnaj1kElAt4athtA/4aCuMfl3LYUUL8xNul/5E=;
	b=q4c+KxWfOG1v4XSstheNu/iBSLALeo5jA92Ua8wbqt0S+MJn3SFMk18JZzvnf4ox6ThH
	 6/Fx3g8OqGVj63MuauOfg62FEJH4N3ZbM5gOzicAArLeTp8nukYefw0Tl8YJkMzb1Gqak
	 kD58Jddmldqk6ehSAAYDGTdy462FgZIAaqEVDjoBXNCdrfa5CZtKS30ET2E8xCb06/WoQ
	 LHM8ECLy1Q2n8AN1xA7wlsQMKNL+jkJIP35fZjIZOBHW8uSLeSJUE8g0gvuHQhFm8sn8q
	 hMmA7mfOQU1VX3nhjkQ/eRJmU6DqYOmLtcQjgXLmLaO/3HO0JjqEJFwOgOOucbsJX+w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796710445;
	bh=y40HcPnaj1kElAt4athtA/4aCuMfl3LYUUL8xNul/5E=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=jeQdixPkk79XdJ8W1KYklVvrXQRgKw0RdrOCPTavKlp8gGFdBOSvx+sW4w3IqhB7X
	 rakJWfaO3pri8CGJrxhLdhrfS9ZvOc67UmZB1Ruce8umVArAPNYx9+VmPhxOAcvo7A
	 2QgXiY3cCUzSH3QGqYG2lEOWpbgU+VfnxzNbbXgSXjQhrx+7qWcwMJvv0zCP0ndktZ
	 q4SivgeL2x/8/j99mFhBJALkz1FihhZXkdjDIbV17TZtxQ8X7Mwk3Q8GYgu1cC1THo
	 GqJSuVBwAL4z5PYq9uzuhUVFx2mH8DcEyD4oEb/1QABlXSl2BRgwYZCrVA9Kt642Q/
	 9zQNE6VViGSJQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4293540674;
	Tue,  8 Dec 2026 06:14:05 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 4DF102FF
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 06:14:03 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 3F6C880F48
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 06:14:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HiJDun8XanRI for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 06:14:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 77F5580F1F
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c001::5"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c001::5;
 helo=byapr05cu005.outbound.protection.outlook.com;
 envelope-from=alif.zakuan.yuslaimi@altera.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=altera.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256
 header.s=selector2 header.b=f9oRxLpl
Received: from BYAPR05CU005.outbound.protection.outlook.com
 (mail-westusazlp170100005.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c001::5])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 77F5580F1F
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 06:14:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=y40HcPnaj1kElAt4athtA/4aCuMfl3LYUUL8xNul/5E=;
 b=f9oRxLplR9o32eya+h5q8h8oNXyb7fIR5krbTmf4DfOXLLfvlI1V/pYeVA23cMhv5KdtayWsVtKQSeAn2fdvYmDVzcEtQxJ3dy++M+VXJuHXn8jojityrOjnfvEqBRc3yQf8rbzkoUE04bMGK5mNs6Yy8LPUuMyrQtVePkYodSjOjlHegs1SDgeEHGn+HCQwsofzq2ySLzmK4+0i6QMPZ/2YyAMoahqyAqRWBMXDx282jFrNKPytbaefxbjKZv3xDQFZHNXrvwUWz/h7Sq7LD99O86x1kj4PxkTBv6sW1j3xEVNJWcljtwiMqpf30OGd0L5yAENI6surBJHar6eU/A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
Received: from PH7PR03MB7063.namprd03.prod.outlook.com (2603:10b6:510:2a4::6)
 by PH0PR03MB7084.namprd03.prod.outlook.com (2603:10b6:510:29e::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 06:13:57 +0000
Received: from PH7PR03MB7063.namprd03.prod.outlook.com
 ([fe80::f6cf:4203:1cbc:cd21]) by PH7PR03MB7063.namprd03.prod.outlook.com
 ([fe80::f6cf:4203:1cbc:cd21%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 06:13:57 +0000
From: alif.zakuan.yuslaimi@altera.com
To: U-Boot Mailing List <u-boot@lists.u-boot-project.org>
Cc: Dinh Nguyen <dinguyen@kernel.org>,
 Marek Vasut <marek.vasut+socfpga@mailbox.org>,
 Simon Goldschmidt <simon.k.r.goldschmidt@gmail.com>,
 Tien Fong Chee <tien.fong.chee@altera.com>, Tom Rini <trini@konsulko.com>,
 Alif Zakuan Yuslaimi <alif.zakuan.yuslaimi@altera.com>
Subject: [PATCH 0/2] MAINTAINERS: update Stratix10 SoCDK maintainers
Date: Tue,  8 Dec 2026 14:13:41 +0800
Message-ID: <20261208061343.27725-1-alif.zakuan.yuslaimi@altera.com>
X-Mailer: git-send-email 2.43.7
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BY5PR04CA0023.namprd04.prod.outlook.com
 (2603:10b6:a03:1d0::33) To PH7PR03MB7063.namprd03.prod.outlook.com
 (2603:10b6:510:2a4::6)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR03MB7063:EE_|PH0PR03MB7084:EE_
X-MS-Office365-Filtering-Correlation-Id: e1ca78bd-9da7-40d7-e0d6-08df54f27157
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|1800799024|366016|11063799006|261009223027099003|55112099003|18002099003|10067099003|261028144727099003|56012099006|261102123227099003|261021123027099003|261021121427099003|261026140227099003|261026121527099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: 9Txt6rUPOUS2K+rXHBjmJ0qlYJ9YBRmxzPdHVmCrQzTZHrBdyUrdY2MMlnjOskeMNwcZNDni1hUwBY8na7tC9Ybkbhnt+2zz2fR5ymnL0hR1qcvzAuNZkiFZ7Rx/mfqIw8s/jI5PWZqP4TAlkD0GRcx1d1qhgJ8YW/wXGDIHO85A1ZuREEshNydo7VsNR5kU2VA3fkJ5JWQVcqqotYkreydD85XaLDnNc+E0A3SyVtgIg7KRuw9KqmYTRPBPKCHRFXO5VNgJfmxYDKgnvLKlo6S9E1WO6S2dmCAWDz5gAKHHcVXzM3rkFZsafEYoi9kPtI/0001qkisJCiR4be1bbqIRQnHsh4Y8oFmPi8hrmgi7IejbNq4HwnbiShAH7ZeWQjFTJ6OJqkb1Gn10NfBFyFlGnQZ2NkvKiLD98xIFx3wDEdy0t9CSatdulJHTQLCL1KGKhtL9NyOFR3A91V0wqDjqTiZ6o7KDm7Cf1I721vESugVn+IKIGwa6IuZqQ/mOFQc3TeG3RgBBmBTmKJrqNNwgsiV8V89XYc3bl8ta9Jp8hsh3c486ypSsk6m09V9T7CjBgYJofGdu+4STOVPGzozfHNXe6eK9otxecHuKfEJPgVmPQeaqHpFWHVFntf91
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR03MB7063.namprd03.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(1800799024)(366016)(11063799006)(261009223027099003)(55112099003)(18002099003)(10067099003)(261028144727099003)(56012099006)(261102123227099003)(261021123027099003)(261021121427099003)(261026140227099003)(261026121527099003)(261022105027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?LXS9IIpPoxFrMcyMIK5q5bJvS6rpAYd3A/A3qPLYChf7c99vfFK5LP4Y6HBD?=
 =?us-ascii?Q?YFBbsy6+tktAQdTcTGimMLXgdly66Y4toXOrcaMisEf4fPc3ZaIYKYzgxi9g?=
 =?us-ascii?Q?lvcXqvbc6MDIhFO6BC8BcEGyx7gcbdg1uHbmTS2eozXePSbbmxtmpd0/WcJl?=
 =?us-ascii?Q?0DN/4KSYO6a+zqQOrHZZU80hlrxvUhPTOYEizKx8FVL3EpGN9KtJbB1uv1Md?=
 =?us-ascii?Q?OoqNr4L/KvUI8gbiFoV+hOHFQPQn81PPS/Alq1y2jLw1nIdmnIZmXLz1k/vy?=
 =?us-ascii?Q?lpTRENN7TJ/X585+w8bPx+rw0Z2ElIsspIAXQKp0w0uzVMza+vsbgZlinwP4?=
 =?us-ascii?Q?uWSRx/Uu6+wgs6n5ZAG3sx5y5WImv9Xx9dHvDKmIhr/uHcm3umFcjDn2VqVH?=
 =?us-ascii?Q?+jxOE4gZ0wmQiEs8Qr/Iq428/JFcSTpcgdaDHfc+BttZDxRPFeoeCOM3BCr/?=
 =?us-ascii?Q?jcP082ITx9aPnH6yIEyyZ2RPRujrUQ4PHgrzCyU9uo+Hq9FyX3VWNLOB3ljQ?=
 =?us-ascii?Q?ggtonTnk33KWJUGIRP95n/Hjr/kB7wZLpo3rE6E3YftHfsC51KIdjhSyg5Am?=
 =?us-ascii?Q?vx9r8ebwGJdoUgRAQsR2WnKySNngb8f0oL5qbFV8yuqKXXNuQxtdiuYcFgeJ?=
 =?us-ascii?Q?XIXU9PfoMdjno9M4du98d9Q3j1Nk51WFZozcWaX28sbbI3Z3Yp+hwo7Wa4Gb?=
 =?us-ascii?Q?Qd/jp9iel67RXwoaNKDx1Xe77JoWxeyrSv4z57BYnrs6Znwz/QNoIEna8ILQ?=
 =?us-ascii?Q?MkWJZkvsd7/9kWaLu5E2MM/d8BHFj3sNPfuLojet4IQk9rH/qo++6/NGgdoY?=
 =?us-ascii?Q?tZwiBWiX3aXf35Cs6tRTdDp6WnoqahTVUOTgqNCOw/CLwiDUIvIDPUbRJEkP?=
 =?us-ascii?Q?T8oIFW/lC3CWPlsnOF+aFAuDijk3zAc85ord3ZS7MCy8siDAhCqUO3ig7yzh?=
 =?us-ascii?Q?WnD/nLAlySmTfl/EAbACsP5aRHGAfwsiwW21gAXlVx3MYTiZ1M1+Ek7/pFI1?=
 =?us-ascii?Q?8icSanzPMK8gctcB70mrzwbX912VvcYIhGkHl39LSQX2p0P/2Q+GzYj2Vqta?=
 =?us-ascii?Q?K1J0lgxKdrdANmfNWrg5RZV0p4hcttJ6OEWrWRQ3EHca7h8nrdQOIRGKnKfY?=
 =?us-ascii?Q?lQF9i9HbSDqSqptxXyIlpHHA7pSJ03DzZW9kDfrIOcl0M0wFjsobXaCjQL75?=
 =?us-ascii?Q?vig7cnLEwd+lGwWY+hWB+V+W1hkhNVqHW+p5P8yGWG3ZLrc/jWNDhvEvgYyh?=
 =?us-ascii?Q?ZhrPXQWRTSXqVhwlZTahIf1QlwACTEqOlXHgmqKRAuj+G+b9SUDZxf0fn9uW?=
 =?us-ascii?Q?b1uVwuZ31zB52IfeSE4NX6+iZ9A5SF74BKKTFCuAD6DRX1f0W/ctbBI0OwhG?=
 =?us-ascii?Q?TJt5ZEM6bfeK3hNSAGmZpX0FptUKVzdje+CE3UGPWKKWVAi+tdAc9CmZw7xG?=
 =?us-ascii?Q?4iZG2PSetJU2/GQrtyzyGBhvnzhde8LszBGjTNQWpBb4H2R6spdIc5tSHqgx?=
 =?us-ascii?Q?7//+EFtJibraHDxdqjJ657XfGUB4ONpj1uO4quJSDw7matuQ1A4diUbeLmZ6?=
 =?us-ascii?Q?sm3BpjrkyT+91JzPTY2FlmKLKlXFGcOcrQA9l31CG+O02mx0CF3L+Rigc1pf?=
 =?us-ascii?Q?ZcyatwGpKhzpYCB+HHhbhDJHA+e+vCpmE6Zn+qfR/UbnRINC4MSnjY6ccnp7?=
 =?us-ascii?Q?h2XDgsBSgycQRgUyQ90v2uECjpb3CqayjKmrer9kYicUygnbtLu6WuHGMaXl?=
 =?us-ascii?Q?/sXP2mVkUNKfxRgyjonv7imYUu/i0vQ=3D?=
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e1ca78bd-9da7-40d7-e0d6-08df54f27157
X-MS-Exchange-CrossTenant-AuthSource: PH7PR03MB7063.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 06:13:57.4228 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Ld4L1n/ppw4wQ8Tsw1jQX6ptVZEfQG1kpl4zGDAk/W6feNloJaO3+uAQINFUrNycX6iMrw4M0Bj8d2JrnBYeQaeqwU5ZKb+7AreAYev3vr4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR03MB7084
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Alif Zakuan Yuslaimi <alif.zakuan.yuslaimi@altera.com>

Update the Stratix10 SoCDK MAINTAINERS entries to reflect current
ownership.

I have been contributing to Stratix10 boot support, including the
series "SoCFPGA: Update Boot Support for Stratix10 in U-Boot" [1].
My patches there covered switching to the upstream Linux DT,
combining boot-flash defconfigs, moving firmware register settings
into DT, SPL save/restore, system-manager enablement, DDR secure-
region support for the ATF flow, Stratix10 clock-driver refactor,
MMC clock compatibility, and SPL watchdog support. That work was
tested on the Stratix10 devkit with QSPI (UBI/UBIFS), SDMMC, and
RAM boot.

Patch 1 adds myself as a maintainer for the board. Patch 2 drops
Chin-Liang See, who has left the company and whose listed email
address is no longer valid

[1] https://patchwork.ozlabs.org/project/uboot/cover/20260605015503.11709-1-alif.zakuan.yuslaimi@altera.com/

Alif Zakuan Yuslaimi (2):
  MAINTAINERS: stratix10-socdk: add myself as maintainer
  MAINTAINERS: stratix10-socdk: drop departed maintainer

 board/altera/stratix10-socdk/MAINTAINERS | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

-- 
2.43.7
