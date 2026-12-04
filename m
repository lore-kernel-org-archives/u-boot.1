Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5FBA606A322
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 10:41:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=MWPFdqsz;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=YCnHThBu
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9C51940E13;
	Fri,  4 Dec 2026 10:41:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tHggmNL9_rr4; Fri,  4 Dec 2026 10:41:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D596040E0E
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796380865;
	b=fj5Wy+tPopY/bGctcpjHFYuIOmS4lgj9boqskxbbRJMVtquUWK+GPvQcM1VaSCE5zu1D
	 K26Y2imQnUG6sJFvHtWyhjP55aWTCAbsnyMBZMsCtQcazSamjMNv18LGf1L6ch0UVmT6X
	 oCDqRXD9zmVReCcOooK+0iZueD3mmpsIQtRiqeG2QqHMLWHvZ8rVNtDWq4u4wvGC/IE8j
	 U0j+0jzgkqe+IUsECtxMU3TN3An46rtsF5ccnsOE9LY/w1BqP90+ccQYQjEqQT/qHL0O2
	 dFElrVf9meYvAWrvvcvtwZoVyJU1R6XF4BXSZAJwTvjUzrzeYS687FtbZcSYmeeRl1A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796380865;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:Content-Transfer-Encoding:
	 Content-Type:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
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
	bh=gGlccqy+qB93ODtbP5QHePz00ZqqS7Ad4+AMqyHBvXc=;
	b=JK+D6KbmPxxNreH7UgiJBaiEpwte/2QtnBZEJSG4U5c8pUvq3VHTUeVoGRn/r7ClzXzt
	 AgNxRlHCmI3zMxgnQLG5PnjZglHDjK12Kr7uoHsfgYQ9kcPOgwgRN2SA3z7sMSuvBbib8
	 SLQA/HIWYzoIQ3MulEV/6GmTQnT9+v82OCgZ86li1h7ndCbvb5jlXgdWbzmgY+dcKDNG5
	 hdli209DKLOgcJSWZpBGHJ0VCtzacINmNUncFwuRTHkTk5PkCEE1W/CTTEtmfNvnyprgo
	 kivQq+QOFczfWnLv/RAg01ROF8YAv+9ZKbMk1Mjt12XqeP6mIPO5TaxHchWym3T6ObQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796380865;
	bh=gGlccqy+qB93ODtbP5QHePz00ZqqS7Ad4+AMqyHBvXc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=MWPFdqszGtx3ZBEC4Uo4kHVqIODahI7/8zzO/7BOClLKO+5fO3H2gWxrssSPaUaK0
	 QMnxU2uOjGuPai9plfQ0J4bDUip/YMGxxRVV6nEdyn8vqYmoGdgNd46OzK0xOCqQEl
	 RsXjZ8cgMNfSij9O8UppRS65U37AIxC5NRFPtpw6CzFKwTrOPv1Odt7Hn2PB0HfuaM
	 JMKcoE5XS14MwjPI0RHdWAEbjlJFU0c1kPppxqAKuJhbBz1TeZow/Ff6QgKa4vnkIX
	 30g3ugTwFZFxMX1EAy3srrJqQctEtPv14fAZ4k58rMi92PQQOhQT6L4N2RjX7TxEfF
	 Pi/7FxgoMdooQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D596040E0E;
	Fri,  4 Dec 2026 10:41:04 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 0466733E
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 10:41:03 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id DE16F60E42
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 10:41:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7KWADLLRfhNF for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 10:41:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E5D136086C
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c201::1"
Received-SPF: Permerror (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c201::1;
 helo=am0pr83cu005.outbound.protection.outlook.com;
 envelope-from=ye.li@oss.nxp.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com
 header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256
 header.s=selector1-NXP1-onmicrosoft-com header.b=YCnHThBu
Received: from AM0PR83CU005.outbound.protection.outlook.com
 (mail-westeuropeazlp170100001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c201::1])
 by smtp3.osuosl.org (Postfix) with ESMTPS id E5D136086C
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 10:41:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com; 
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gGlccqy+qB93ODtbP5QHePz00ZqqS7Ad4+AMqyHBvXc=;
 b=YCnHThBuLnfsoHN5IkWEZKn0/QfVUQ8U5OTh3NxGdiP1iPV3X/PgfbsEXZXS9qcPPsY6vDiI2fBc4h61BPAa/eB3qZQvy30h/rzwufnHNZ9dwT7b2YmTvHq1byimuFlmequ48EjZFVauMLyHNcOXOdqfl/U39URyyOlm61ZqbYGaMvVBkMYAsx8yXIZ3TeymS1XsmtHPyMAQKrXHyBF+ehcWId7Z2Wnud5z5r+gRTysfKEt9yWCD9xqtQlXdIwwZh+QBuNF9eiLhWACCFIhGIX/jepjSIjORA6v2a1eTBhSzmbY+kJuzbbWVUIj0hKrC91UbLOusA7Pk4ppHi1bGcw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AM0PR04MB5121.eurprd04.prod.outlook.com (2603:10a6:208:c1::16)
 by AM0PR04MB7121.eurprd04.prod.outlook.com (2603:10a6:208:19a::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 10:40:57 +0000
Received: from AM0PR04MB5121.eurprd04.prod.outlook.com
 ([fe80::da59:a278:1b1a:4592]) by AM0PR04MB5121.eurprd04.prod.outlook.com
 ([fe80::da59:a278:1b1a:4592%5]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 10:40:57 +0000
From: ye.li@oss.nxp.com
To: festevam@gmail.com,
	u-boot@lists.u-boot-project.org
Cc: peng.fan@nxp.com, uboot-imx@nxp.com, alice.guo@nxp.com, ye.li@nxp.com,
 carlos.song@nxp.com
Subject: [PATCH 2/3] spi: fsl_lpspi: fix multi-block transfers
Date: Fri,  4 Dec 2026 18:45:52 +0800
Message-Id: <20261204104553.791059-2-ye.li@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204104553.791059-1-ye.li@oss.nxp.com>
References: <20261204104553.791059-1-ye.li@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2PR06CA0015.apcprd06.prod.outlook.com
 (2603:1096:4:186::7) To AM0PR04MB5121.eurprd04.prod.outlook.com
 (2603:10a6:208:c1::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM0PR04MB5121:EE_|AM0PR04MB7121:EE_
X-MS-Office365-Filtering-Correlation-Id: 61f863a9-e1c9-4b8f-0d6d-08df51f3145f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|23010399003|19092799006|376014|18002099003|22082099003|56012099006|261028144727099003|261026140227099003|261021123027099003|261022075727099003|261022105027099003|10067099003|261102123227099003|261021121427099003|11063799006;
X-Microsoft-Antispam-Message-Info: 5iOF5g8OVoF7Ngm/NtoRSaAm2jj/k8C6UfVRvSeMEcEM6wE3Tth0O94BwnKiBPLTlPMGTvDkCz7A4zCT4RuTgPFjeua6XbQvA94GkVNEZufiJquk5O9qWcSOwclz8LgF2FGmzBreEjTZ49jCe94ELPnn0YvnOao/uPSJGYPinY/MJhnv2Pk+dmRonIfjvVKWZPmtHgvSV+4VyQ5XpD3KhLDan05x+neeABGUAmpjN0jFlUjsOKxNX4RoFsRUxzyVyV2LSD38Ts4ccvWJFViYvPdM2eF1eUX9k8LGIOR/808PHdOW3sNzf9QH+XGjUPDzUVIwmd1q+dpy5EiY84A/t92pm3+8XMDlHOr6KTvH+lpbRgVPRtpD/Uj1Gz47yE6EOT8TwXwNDJDKmeS2UwWu3RD0pvUVzfczt2HfpTsmDr6KNek3yZF9fyZWUAKnbYYLOdlbXAcds2LEgBLz2fG3vWG7SOl5Or8KfZ3mzhbwztXwbxCjFfGQNgmU0ED7fpxkvoDntRltfsAlDKASZLNV6RmgTIUv18zWk6ZudIpUPwMUtXY8wbe0ojOTwSiuoydzofqD57U9fbdgq9Y7yCHPzj9BRYAzt2UBTd6lCHU0l7GRB3t2de4nWyy6KXCo0qPXFwfNexRA01BebBfsqwqGw4CDRB4ldskWNf3sIeFoxWU=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:AM0PR04MB5121.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(23010399003)(19092799006)(376014)(18002099003)(22082099003)(56012099006)(261028144727099003)(261026140227099003)(261021123027099003)(261022075727099003)(261022105027099003)(10067099003)(261102123227099003)(261021121427099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?MGLaEDkctkhAz5MQCZcJsXgp6VqL9umDBbzU7l4iIKx2N6flGgretDhoVNbG?=
 =?us-ascii?Q?dEj4w8+XHGyAijg4VHu1zWoYdBskng1XK9P0grrJBvyviICqU/116Mzqvuu8?=
 =?us-ascii?Q?Mey8Q+rjE2lai0Oj7VXWcT0e71sXX2FgXIqbe4fLbDTJWzk17Pw7w0Dl1EE1?=
 =?us-ascii?Q?x2RbFQqFN1IyDybH5MkPUWri4BLWscOXjeXyZMUM1CYs8sdaAY+PKKm2Yrqt?=
 =?us-ascii?Q?XYv+e3IGRscseFFw5vKJiYBYx6Jox05tXC1BeLigVTC3oqgvV/FpAFjE3erW?=
 =?us-ascii?Q?AT1ryZr4GOKOovnFGW0nBpQ+IYuRD8Rn8F10ktTugfpEFA4TfvMwiPvwvIRb?=
 =?us-ascii?Q?KKE/CVLLfyfuGJR4VZpml/CRqew2K+1hV+FijNjXU/zJkjF1JjzU5209OtlM?=
 =?us-ascii?Q?JCzWfm+NC7PCWv8i5pXgjZuuvf0d6meW+aSIEISvXEYdhlI17ysTa/7zNUE7?=
 =?us-ascii?Q?rb3soUzWrtAn5HFLjb1Nj8Bo7lpufnAs2AF4sSI8eknKg8vMuaZ6c1TgBNbC?=
 =?us-ascii?Q?eg8YtcifMWvLuEFmUR2PyTII0elYV8webZY8FFBHfY2wSfh+F0iEXGHoANkl?=
 =?us-ascii?Q?3QJsiWTafpQ7et0l0temDTqLxUNAurjp7kk5o8dbeRiypXxpg+imWdDGedWB?=
 =?us-ascii?Q?Fs9FVUuESaUsICBDy1c+fXQu+uOtMWyXXGQ+nIr4erTzqI8b5+vdktKlsWs1?=
 =?us-ascii?Q?vpocLUBi4JW29aLc6lWpNV7u2FYZgnk0eACI3rdR/QObqKYLQgOkdbIIH25B?=
 =?us-ascii?Q?nYVzJ5r+aWaWhw4jnlxxFP0VMghSN9bltGz9yn1lORsJGKLGyB6Sep36NbW0?=
 =?us-ascii?Q?WpYOnaIDP+arc0dz0KoBA820xkjbyAPm3ZaSkflswAQWEqbb36VYJWlLXKtt?=
 =?us-ascii?Q?b8M/HzLU8drSrOaq1vrA/csAC1K4voPV+SKiNNvgD7VBCpgX2IRa/OsuxBZh?=
 =?us-ascii?Q?w3ji806No+MvZ8R2sqGRLXSgHF/EEZKxYjKj7uLhnvnUBLjZza8u8lQGpo0f?=
 =?us-ascii?Q?viBSZFWKP2zXNzJjxoL4IEBW+kFlmDRHofVdBqUsrEy4T8+GQB464eKS50Zk?=
 =?us-ascii?Q?vPcDgs6N8mquQ/o+RhnD4T8aBxt4/wUF0Iqn+zqn2Q5preWgDM3m5mWU8hOc?=
 =?us-ascii?Q?lmgOUfwGRlVVaQmdorZTIShB7t8IEHM65TvDw1RS0DQoSQN5vcUaU2mAN6ob?=
 =?us-ascii?Q?FgpcCKweK+MVgEgU/V92TqM5dxtSX97gshftF61/JK72SD2Ok98/6rXCnd1T?=
 =?us-ascii?Q?EWC3gCa0upC1R8otollvh7HUEKdS1U1OFaVlHzXc6IM8hybOH77Oqn1yJwes?=
 =?us-ascii?Q?L6a2lNlaWV8K7t45PyAnfZGBtVeA6YCWlyvX+kkzBmP+zfL5Z1K200It0Mrt?=
 =?us-ascii?Q?B123D1FICqdSXZ20BY2sluiDINO3bSo3b8ok7yYLMimeySbNz+Mi4KOBnrbt?=
 =?us-ascii?Q?KE49wup8H56TxB/6/ibMnMj9d32xe7kJ35GRJaKnWbEWbnrQDMEzV4DvqJlg?=
 =?us-ascii?Q?15p6c7grCZQ1zbnKV2hhct44+VTB9yH5kqgmsmS1xyBU6ymfhW7Dx/TVOTH9?=
 =?us-ascii?Q?hzhHszJ4UObZ1O0dymLMZ2zXpWntKReDmYm5AydYdSTJCYG0WKv8ouB1r/ia?=
 =?us-ascii?Q?83BebIPBOsG1LpZmYejG3bQma4Ug4dw1prvFIcUD8Gst2jrQNg7f89wExaru?=
 =?us-ascii?Q?oEZcP+vyyAPLQeA8el8k+CsyfYCVv0jMgCOuZ80pfLFYtegI43B+btDKEjJz?=
 =?us-ascii?Q?nq8V5tfkflSohtySXhbT3ZYHhutMUog=3D?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 61f863a9-e1c9-4b8f-0d6d-08df51f3145f
X-MS-Exchange-CrossTenant-AuthSource: AM0PR04MB5121.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 10:40:57.3680 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: RUY8b75t6vSubiyK+FIAn4cdae9sHe/IAETKnO6lmRFIEH3b4GfOU8G63Zjg0iUa8xy3S2bUVkx85rgsQhi4K3psFXiK1gpo/hii+FemjAk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM0PR04MB7121
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Tycho Kirchner <tkirchner@emlix.com>

fsl_lpspi_xfer_internal() already queues a transfer command (TCR), yet
spi_xfer_single() queues another one for every block. On i.MX93 this
causes RX timeouts during multi-block transfers, e.g. when reading from
a TPM:

  tpm_tis_spi tpm@0: lpspi_xfer_single: RX Timeout!

Writing TCR (like writing TDR) pushes an entry into the TX FIFO. That
command entry races with the data words: if it has not been pulled from
the FIFO before the block is written, the final tx_fifo() write is
silently dropped. The missing word is never received and the subsequent
rx_fifo() loop times out.

A single command word is sufficient: per the i.MX93 reference manual
(61.3.1.1), it "controls all subsequent transfers". Drop the redundant
TCR write in spi_xfer_single() so data words no longer contend with it.

Also drop the following "wait until transfer completed" loop: it is
redundant with the symmetric rx_fifo() read below, and was broken anyway
(it looped while SR.TCF was set instead of until it was set, and polled
RSR instead of SR).

Finally, wait for the initial command in fsl_lpspi_xfer_internal() to be
loaded before queuing data, so the first full block cannot be truncated
the same way.

Signed-off-by: Tycho Kirchner <tkirchner@emlix.com>
Signed-off-by: Carlos Song <carlos.song@nxp.com>
Signed-off-by: Ye Li <ye.li@nxp.com>
---
 drivers/spi/fsl_lpspi.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/spi/fsl_lpspi.c b/drivers/spi/fsl_lpspi.c
index 7dff64cafad..6834eb9355c 100644
--- a/drivers/spi/fsl_lpspi.c
+++ b/drivers/spi/fsl_lpspi.c
@@ -264,8 +264,6 @@ int fsl_lpspi_xfer_block(struct fsl_lpspi_priv *priv, unsigned int words,
 			*tx += bytes;
 	}
 
-	writel(readl(&priv->regs->tcr), &priv->regs->tcr);
-
 	for (i = 0; i < words; i++) {
 		ret = readl_poll_timeout(&priv->regs->fsr, status,
 					 status & LPSPI_FSR_RXCOUNT,
@@ -316,6 +314,12 @@ static int fsl_lpspi_xfer(struct udevice *dev, unsigned int bitlen,
 	if (priv->active_cs < 0 && (bitlen || (flags & SPI_XFER_BEGIN))) {
 		fsl_lpspi_config(priv, cs);
 		writel(LPSPI_CR_MEN, &priv->regs->cr);
+		/* The command occupies a FIFO entry until it is loaded. */
+		ret = readl_poll_timeout(&priv->regs->fsr, status,
+					 !(status & LPSPI_FSR_TXCOUNT),
+					 priv->timeout_us);
+		if (ret)
+			goto out;
 	}
 
 	if (flags & SPI_XFER_BEGIN) {
-- 
2.50.1

