Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76253606A337
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 13:15:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=t8lRfqUJ;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=sMFHKZDO
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 48E4E40741;
	Mon,  7 Dec 2026 13:15:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nLyPVbQofP3g; Mon,  7 Dec 2026 13:15:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 418AB406A5
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796649318;
	b=TOD2DBbeEaypVT+ezBDpwsAbfviAd6y6gG9oGxW0oRU0dh1Ofv0Afe+DL24kNHc96D54
	 QlQ0YQ7bKWjraankrGRKBify4IPOVo0lQB5zhhRKV0CEieNZ72f3esG9XRcNn2Hc7H0/0
	 UeLnG9Z6Z3goBpfW5uTIaWZx+vTHwcGc75K/GO9DPRPVjfUg0ym99scoB3mNAd3yJbbNG
	 FdexhTGuPHtVCQeAgyVxsoB38sAcLO7GrGqPlIMGnkZ0lXvHREH15OhtLFAwgJLmpuRdb
	 m6uLUcUE+e8K/97Hxwx0BKWmaj17jzb/8Yg9Ai5i4ArR35GbPTdzGE6vgd7EMJ9fvaw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796649318;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:Content-Type:Content-Disposition:In-Reply-To:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=+XYlM3SP8D/i0zzyVtMiAh8usAkeNtVOY/ZydP691Tg=;
	b=b3RrzGz0exU7+k9RqsL51+2YP0eEOle8K7CVvdRwc3DTBteXntod4L1gNCP0rLCV6pO7
	 0x8Oyb2GAxCUTR16EAlwGTRD/8ylSaGvnhzx3FMiKYnAIiNwkNVJUtkjF65YRKAndGvsm
	 eqmoh3JxpDZLfHOW/qgv5UKTzYo/LKr81qHKA8epX/d8A6zUFxK6UV/O+M8UKAUpMLSjz
	 PR501lhnjWhMHeHfz9vWg/odraCqaV+EWAZI+lB8cSR1dddsv3FgM6KDjMkYfroVermkn
	 m4EgUSvCOkTC81e6Pxs2kx+AvSFIdBHXy8bQFdiEa2bu0ogYtH15iKXLLccDkM6x7YQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796649318;
	bh=+XYlM3SP8D/i0zzyVtMiAh8usAkeNtVOY/ZydP691Tg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=t8lRfqUJC2N8SQQQwZhl4uFE1gVNBgWhBA2wVxJhPzJshhKanN50qlfYChg64vfdP
	 5w/0hUXhRSgo63DGGvaSalQ3i2c8ioFSTce46KjySu/qYsJLRCwB72kBm3PlqkfQrQ
	 +0k8XPts/EfSFUnU1H3Pfsv56rspDpDE3H+/S9Ztwr8l2Fyel2Cgh+QuecR3OnS5dO
	 UU8kEyXXW3gt8ZtlgbHvHhplZAd0L2NW+9SbLYGwWKh67WWu3Q/Nf+L71If+atD7RK
	 3LCvRv6D+ZoNftbKe+YR8Q/EgSETXxnsBTBE6HhG+2ikiwVgdjEV7FdkS5dVEmjISS
	 k/GedXE+sWqAw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 418AB406A5;
	Mon,  7 Dec 2026 13:15:18 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 25F1B372
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 02:16:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 0BF2180E96
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 02:16:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MeV87J--S0Z4 for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 02:16:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E7C6280BE2
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c201::1"
Received-SPF: Permerror (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c201::1;
 helo=am0pr83cu005.outbound.protection.outlook.com;
 envelope-from=xu.yang_2@oss.nxp.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com
 header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=sMFHKZDO
Received: from AM0PR83CU005.outbound.protection.outlook.com
 (mail-westeuropeazlp170100001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c201::1])
 by smtp1.osuosl.org (Postfix) with ESMTPS id E7C6280BE2
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 02:16:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com; 
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+XYlM3SP8D/i0zzyVtMiAh8usAkeNtVOY/ZydP691Tg=;
 b=sMFHKZDO2g+txKwK4Zsv4H1++TNGjCGFIyXF1g3euX8LdOoulukHOKeDwtJmLmkJELIhVgq7Bza56JYIXYaQCo0V9TOw1MMK8c7SN85G1drtf5yMNp1pg1FabE3miQ61KRxy0qbfkFC4KdO7f38dRCA4oYaE0+DX5J5D4Yvhib8rzUbgyKpbcuSBeQW/YkjiQBX1gbOE+50GeZKclWSCrt7j03hIe6ASPpg6P+R3wVfRM0L2j5KTQP39Q0THROtVlGpKzbd4uoPfldY3vugKg6XfhrkkT2GWaJX3tjjqfyRv+YPv+CaT0P9Dq1bvuLRFDMw1Aa4GmhrJXBpB/Diheg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from PAXPR04MB9422.eurprd04.prod.outlook.com (2603:10a6:102:2b4::21)
 by DU2PR04MB8855.eurprd04.prod.outlook.com (2603:10a6:10:2e2::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 02:16:26 +0000
Received: from PAXPR04MB9422.eurprd04.prod.outlook.com
 ([fe80::54e:28bf:aa85:d25d]) by PAXPR04MB9422.eurprd04.prod.outlook.com
 ([fe80::54e:28bf:aa85:d25d%3]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 02:16:25 +0000
Date: Mon, 7 Dec 2026 10:13:11 +0800
From: Xu Yang <xu.yang_2@oss.nxp.com>
To: Advait Dhamorikar <advaitd@mechasystems.com>
Cc: Francesco Dolcini <francesco@dolcini.it>, 
 Marek Vasut <marek.vasut+usb@mailbox.org>, u-boot@lists.u-boot-project.org, 
 Stefan Eichenberger <stefan.eichenberger@toradex.com>,
 Xu Yang <xu.yang_2@nxp.com>, Fabio Estevam <festevam@gmail.com>, 
 Stefano Babic <sbabic@nabladev.com>,
 "NXP i . MX U-Boot Team" <uboot-imx@nxp.com>
Subject: Re: [PATCH] usb: dwc3-generic: support i.MX flattened DT
Message-ID: <udutappwgcetj46ceyugohsgp2532oe7s5woqrbulaqdmzavdq@cflt3twkgch2>
References: <20261204151537.333228-1-advaitd@mechasystems.com>
 <20261204190844.GA330505@francesco-nb>
 <CAAPs2HRQvyXHgs1_GdkHHkA+_ecEqk2aNC50QQ7HjLBD7gqJjw@mail.gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAAPs2HRQvyXHgs1_GdkHHkA+_ecEqk2aNC50QQ7HjLBD7gqJjw@mail.gmail.com>
X-ClientProxiedBy: FR4P281CA0299.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:e7::10) To PAXPR04MB9422.eurprd04.prod.outlook.com
 (2603:10a6:102:2b4::21)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PAXPR04MB9422:EE_|DU2PR04MB8855:EE_
X-MS-Office365-Filtering-Correlation-Id: 9ef93dcc-67d0-4510-9d35-08df54081846
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|19092799006|1800799024|366016|23010399003|376014|11063799006|4143699003|10067099003|22082099003|18002099003|56012099006|261028144727099003|261026140227099003|261022105027099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: kbcvZ4y817blZz9wEd+XnoTpG0SvdTyrf4eX22oEGEHyBTmiQOh5zOZ/Id+XasamVEt/Ctz7zGUCqxsEFlu3VUGbJ5fBXlOmVKBJvc5WPS38ZBoOASgfVolNQQUpdbqfPy2fxAPzwPWKIzuAmQ2envtZT8Bvz/z2RLNYS0P+jR2JsUpw/YKt4asihBGYNc8cUADqWkQVQ83q+ugB9Z/IBOqhS6LeEDC5YBwdqptm6+aRieY+Iplwa+4iYuWB5Ds5pzrgNfKhaGurkrl8CcikUI/SwsGqyfyJvvVUUswQtruuToafrHRML2SMh6++DkUm23fWEtYNPM7g0SAxKx2pJHCiTDZgtw0vBQmFr1cuOiCqKFLDlR1LyrQd1q3ysQO52Yrmtz7jn2tkG4HDezu2WZ0NsjGXc0IDBfHI62EVzBQGgb122cP8BY/Z+569xKYMStBhrtli7OQdN44yAdoVH8dxkkCXDi8n0oEwfojdF0GcKX0VLT1cSzmWhheRxs6ehih+ntaEwDFCDymRj98YjCsJ0F7JhcbTNDSArXJGIuCD//t/nhIc9O43qHIbWkDolzNhs7s/sfpKQ4A8da30HcnVo6af/a+YaDzDl8zt4wPJbKalZMn7gN0BTHDVXQsMD/Jn62m0ceyr9uhmZurGmonoj4JD6e6A9uC2PE0CRqo=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PAXPR04MB9422.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(19092799006)(1800799024)(366016)(23010399003)(376014)(11063799006)(4143699003)(10067099003)(22082099003)(18002099003)(56012099006)(261028144727099003)(261026140227099003)(261022105027099003)(261021123027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?CgiwpN+HtNPHkOG1y3MsE10BMTMvV3eZD0CSk/o1k1gf7cc1hDPlcP0TJaWF?=
 =?us-ascii?Q?9qF7tKHS31wJWj8ocQ6rWpab4vUMQDs5yX6ESDB0LjvqGDWhYHr40kIyaEQH?=
 =?us-ascii?Q?Yb229iQZhgTs5pBhh6DkRP2jQXqvxWnUObG+jnm88njHHGXuT0C770oxq4Am?=
 =?us-ascii?Q?CgWSlKxTX3qcAvpLxpBHAgoub0HlyppyE1baCdwC4RR9rEFU83FrFfoNs1J2?=
 =?us-ascii?Q?YatUsrFL+aEJvLddms/VfarZPJDLGed5wg6tSkv8UBSeoSvGZrnpf7LofBuZ?=
 =?us-ascii?Q?kUvFVDaeGYxrvTKODJN/juyFcmV4htb5o6Sz4bFUkyxCPuXT55IkYAY3brOF?=
 =?us-ascii?Q?YiY4rfnKb/E/S7zRhkggUnZlwPTFcgbqJv3aYn3MERwJ1dCDhcj7xHyGYCkw?=
 =?us-ascii?Q?ZL+LYKv9TfSPTAp//irXfi0R0NZL9IYmPegYgqlh9Tu8OlTDZ+N56abhQqex?=
 =?us-ascii?Q?tf9yPROTxP2W8yzut835lFCkDkv/tUv54I+6vWHKrvYGYUqouLRXBbHopraE?=
 =?us-ascii?Q?n+CLlDhlwKY4SmyuGfn/Q4VYbFmIsfxeafCiXlrPIDs6bIkfG3hB0fBgc4C0?=
 =?us-ascii?Q?DbQZkI77xLx9bBJVpfaatTD0NT2os2sCrlgcHKNa9atrnqpxO662jWxaHL9V?=
 =?us-ascii?Q?gO16M0Mxz8SBtIoAOg0BMeLT3Z5iPmAfj0uvnowDbW9rtJg793ma7dZXFcGG?=
 =?us-ascii?Q?DFyzQQ5kZyl4MMJXczJ23YzO7071vRW8dWLc6hD1i5HSdnj8LzbjZYEveJy3?=
 =?us-ascii?Q?FmZlzg2uNdflDm2TtjwoRDBx4JJod3C84SJf7RMk0uV5zn3PDXRYguczemNi?=
 =?us-ascii?Q?0IUs2/I785uzXrrs+uPp8ULoKiXV8wxubyAwk4F46pabIXBUrtVlAiN2n+fO?=
 =?us-ascii?Q?iBgo6kjdtkmiEqjQTNEXBDXQ+gx3hcdtAYcHpuxY8PTR2n9ajbYPI9+THt5y?=
 =?us-ascii?Q?9BUURXntOTHMgr5llIuEBL0dKma44EFtgJSlGq6iYV6Vp6P3g7NfN5RkUSmf?=
 =?us-ascii?Q?3NoBsKncbMaytky3yGuu29s3wZD9j6uRW1IzdtBcQDqFUQ0+rG53ucZ4uPj5?=
 =?us-ascii?Q?mjfkLL/Bhk+C94KVYqAUXOf5MvBjupIqYkbWP4YZjBUP2cppTG7MUW7PSapZ?=
 =?us-ascii?Q?peWTPHCLe/Sd2HTH1/qvAw0Rw4fTtEafXSD9onWlbAuD68V/gVyRH1zFzJmd?=
 =?us-ascii?Q?E+xkNUwSXYhS8zl+seQqTkeRNvXvA5cU4GwSW8rYIJQy8EHAGmhsknLssNiH?=
 =?us-ascii?Q?QhJN3mqyBmITeU62lTMyYmn754y+rLuGukjspBRhzjQJqxKBzMYQ12PiIS+1?=
 =?us-ascii?Q?YhLKdlcr6l+UH/QsBu/8SDNn+jcfOWF5undLj76/A68TpE5uL0hzPKp/ahid?=
 =?us-ascii?Q?zUwfDIIOTcremq1vgeL72iXKnnA3SnFiB6H1WFHNQYT/42iUCzh6gfcwDI2b?=
 =?us-ascii?Q?x64jWpz7i/c+L18gdCh7d4cREHYipW4DSSyEVZ79o441efmegZODYa03wA97?=
 =?us-ascii?Q?W+AijdzrmjPuF8isLSep/NSV4TlHCfPBFo30g/e4+TQjHUlwgCXU+iPeFOww?=
 =?us-ascii?Q?HAuZ/coOROisuFMJ1IQfwYRZ5E7wy/OQJbktwC0jBY9eDO1LxYZjrGFZVFhf?=
 =?us-ascii?Q?/MD8NQRsyE4RJFJXsJe3FLx3tM8e8YIjYjMXsttMXasP2v/VwbHRqs2vJX1X?=
 =?us-ascii?Q?C0U2RYjYdRYsI6odwHAtNXxbEAQZ7MwtG3/dhr/x4q/z9FeZWHWuJDbeTqFQ?=
 =?us-ascii?Q?Vlp6LRhOAR2WgY3Fk9aOlBVTmzjIYiee6rOOCUGWelw17w5V+a52?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9ef93dcc-67d0-4510-9d35-08df54081846
X-MS-Exchange-CrossTenant-AuthSource: PAXPR04MB9422.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 02:16:25.7648 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1096IY7SyIgIBmPoWIwWFvrS7gDTHYn6vmO11jRBRheF6nLIJgKT9aos9nQqYZ94NuZPAPo/XpSOOUBrrT3RLlhpjrcmrxVyP7TFAscPiV2DCTpMFAeohGazzUIp5luY
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU2PR04MB8855
X-Mailman-Approved-At: Mon, 07 Dec 2026 13:14:56 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FORGED_SPF_HELO,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,T_SPF_PERMERROR autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Advait and Francesco,

On Sun, Dec 06, 2026 at 10:49:55AM +0530, Advait Dhamorikar wrote:
> > Not anymore
> 
> I thought it was on hiatus, didn't know it was dropped altogether.
> The i.MX95 is supported though, I'll submit a v2 corresponding to just
> it then.

I said it because i.MX8MP u-boot and kernel share a same DTS file, then the
u-boot USB will not function without driver changes if only kernel side got
changed. I think the i.MX8MP DTS can switch to flattened model upon u-boot
side change is ready.

Thanks,
Xu Yang
