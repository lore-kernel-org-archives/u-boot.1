Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0268606A32D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 18:14:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=uPt8uN2I;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Y0aKNhWV
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5FE1D82352;
	Fri, 18 Dec 2026 18:14:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gFsEJwHxf8eF; Fri, 18 Dec 2026 18:14:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 60BA582347
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797617672;
	b=tFtbVGCQPwRLOnATGhNa/C35qikq3q7N2FxiK3MW+HxZr5eb44Cn6lnO1nHsA7VfhuYd
	 6JIY9A8KUbAryPn9Aa5bnkOcRG2+Z6g2J4fpMKDdr8ZtAlsOBl9YBfLJv7H2cRGobCrQX
	 0lqAcGE4fTGh4q1xRtZHfRb/RQzR/aRcGz/JPtYifHvlgABb7dyFJZbK3mFIW7wTsBmEO
	 JLzRoh96D6/QsUbwPjqP/Y/kT4NPj/cE4IfK3rDZ210R2OTEYLYQGcitFqUT7P7LD1I+p
	 4zn5iaWvC5Rco8bJYhuxwo9Bg6XLA9NCv4Of+UYuRN0JwD8fjxqIDYkWLdy3EhfTufw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797617672;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:
	 MIME-Version:X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:
	 client-request-id:request-id:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:
	 X-MS-Exchange-AntiSpam-MessageData-1:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=rB1xcfwjHF8voW+WvxvPFc3LHg7K0eOWhZHQrD9sYMc=;
	b=URboMqVZINin5GbqYFqD4czgBDWqO67ih9L1JJPkbnVHu8kzOaTCaxx7GPHXOJZgyF9h
	 XdhlYsE4WQWujx44LcYg8SkxxXg9SMd6KX/aG4fdqaiwygcRBVxQWon86k772l5bQcXql
	 jU5rnIP2OiuKu+gHSecbYGsH8CD1MhTAlQJQnUfwAO+urCsrdxKp38/B51uH4McvdXrhj
	 9R/e2KeQOiWcdz9UkR9ktMNeK/G4lYUBcp85VM2OEkzQxrGse4T5a+ATgaGgmrJLFTK+h
	 zpKOs9828Qvpfoy175uV0B9yKA4sAC37Ir6oZ5IEtjY4Cjxj8HPam9RCJqGj/ozvrFg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797617672;
	bh=rB1xcfwjHF8voW+WvxvPFc3LHg7K0eOWhZHQrD9sYMc=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=uPt8uN2IK8w4TpdCzxM3Nys0yAC0wf7xZ9VytF/0jSYduMvVGk0pUXpGdtbVVbraJ
	 AVZXijPR6u15Mzf+pEbixxUXf+iFLtlNC0JOMSjoYomZpjuZm2Y4Vi4HUMURGwsfee
	 uCUJcW1hwL4kUkNqKm/lkchjLrfHvncIwhP9cxQMoDp18cGixdNDUXLS0v8Aio3F0P
	 7ntoZ6z4lDm1TASfiWQrQb2IrZrvm1zO2y01bHkvpLFUtnCX2sbHqwZ2iYv9vOe5ZI
	 ut5Nkm6xFRq7uzlfHc4t/NGqn6PdiyT3I1HUtDJNVPt+YrTxTOBtQN2fBR6SyjoArg
	 /f6OOnmsuwrWA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 60BA582347;
	Fri, 18 Dec 2026 18:14:32 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id BF482D7
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 18:14:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id A54D940124
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 18:14:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eOlSPVzXkF4N for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 18:14:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org A1DC340097
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c201::3"
Received-SPF: Permerror (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c201::3;
 helo=as8pr04cu009.outbound.protection.outlook.com;
 envelope-from=marouene.boubakri@oss.nxp.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com
 header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256
 header.s=selector1-NXP1-onmicrosoft-com header.b=Y0aKNhWV
Received: from AS8PR04CU009.outbound.protection.outlook.com
 (mail-westeuropeazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c201::3])
 by smtp2.osuosl.org (Postfix) with ESMTPS id A1DC340097
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 18:14:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com; 
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rB1xcfwjHF8voW+WvxvPFc3LHg7K0eOWhZHQrD9sYMc=;
 b=Y0aKNhWV1X7n8PYnlOvNi6YuUWA5Kk/dKztbdivjLMMdIKlJ+vluoFDRanZnZjSssGmx+x3uRCUxf7bBtsOG3RMMfibTpXnDg+UjU+qgFaukGn3t8OX8zkswj3qPXwT4RJNd9ZRcECs6j+ohhpDdAP1a/zYd4+OOSko9udWHMZD4e6FmWz1xjsMwgradlWn4JNv5i+7ABn+eIcbk5mWOhBy8Da7gtpVz54rkUAZekz4ugcrc1TcEcsGgc619fO5YYxq4EDByDdAJw6IOEEgD2PO6BAv6EtHsYgQHqrYCdRj3gnVqiwfd/3vlrZJZMdsZYZqATDbHgg/94GwR8TxAog==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from PA3PR04MB11203.eurprd04.prod.outlook.com
 (2603:10a6:102:4ab::13) by VI1PR04MB6813.eurprd04.prod.outlook.com with HTTP
 via P2P; Fri, 18 Dec 2026 18:14:25 +0000
Received: from PA3PR04MB11203.eurprd04.prod.outlook.com
 ([fe80::80e9:ab1c:dbc4:6930]) by PA3PR04MB11203.eurprd04.prod.outlook.com
 ([fe80::80e9:ab1c:dbc4:6930%6]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 18:14:25 +0000
From: marouene.boubakri@oss.nxp.com
To: Tom Rini <trini@konsulko.com>
Cc: Leo Liang <leo.liang@sifive.com>, Tim Ouyang <tim609@andestech.com>,
 Yao Zi <me@ziyao.cc>, Raymond Mao <raymondmaoca@gmail.com>,
 u-boot@lists.u-boot-project.org,
 Marouene Boubakri <marouene.boubakri@oss.nxp.com>
Subject: [PATCH] MAINTAINERS: add OpenHW CORE-V custodian
Date: Fri, 18 Dec 2026 19:28:26 +0100
Message-Id: <20261218182826.1050614-1-marouene.boubakri@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR4P281CA0342.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:ea::20) To PA3PR04MB11203.eurprd04.prod.outlook.com
 (2603:10a6:102:4ab::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: PA3PR04MB11203:EE_|VI1PR04MB6813:EE_
X-MS-PublicTrafficType: Email
client-request-id: 695b7bec-55ec-412d-850e-cea18900c47c
request-id: b52d3542-9ca2-4287-5687-08df5d32bf72
X-MS-Office365-Filtering-Correlation-Id: b52d3542-9ca2-4287-5687-08df5d32bf72
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|19092799006|18002099003|10067099003|261022105027099003|261028144727099003|261026140227099003|261021121427099003|261102123227099003|261009223027099003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: 0+68FrJIO1zXxJybb0RoUy9Np3d3mt0QrAVyjzGrXuH8ZZIc/dr+fvJ09RbIMwjcBvpTvzpEPb2OdAxe0OKfASWbDeanF3oESD3I+nBLYz0PNVxQzVphbmJRM/jScbfQOrw30AzwFuDs2w+djYPtPChVQaqnQz/tFhT4dT3SdX47Sph/8a5Qrj0Noxxa9U9O8VMgf3C/XJEiWR0V9qtKPqooCm+/KBEZmrSRYilIDHCKt287Cy7jAkKV50t1kPrtIGRdqK8BK8nLj5NsDDVfhFKN8IenvQ+Fn34uDw1VDG3Erm4SK/Egsdsekd13dZ/YE5O55+xnAiz7xc5iSPWzjbCFiKBVjy+IG9OvJO2wJDmjgXuOVJ+P08aeFIPWi04bk/xeUkjuQHuAAWSVUIhkHW2BXU8j9/NAfhXsT/VeAh8jhQCS1ymk8OYO9g2cYs9tS62zAg+OowSS2i1H05QAH41tiBkTkHWmkUKpYy2/2zyyJ876/NVeX744f2U6VWoqMOtFE1GttiaLzVvKrBzTwxX8H+kfHttjFdtlujmaMT2YxpKtFypkvdYmL5jhF/W6zsEMF2BKMTTk3DFq9fd9mYD01X8yT79xqRVa6TwLk2VbSxuHJEvP947RgUQ0wT8F
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(19092799006)(18002099003)(10067099003)(261022105027099003)(261028144727099003)(261026140227099003)(261021121427099003)(261102123227099003)(261009223027099003)(6133799003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?0Pi6/D0HczU8MsVSmq+sC1Wi0LQEFGXoEWfZrj6qCdJnM+h6N2z/QQWJk2Bj?=
 =?us-ascii?Q?bk9/GdcS1KdCcC8DfxXYPTrqLufYBq4ZVwL2vgEMEUcd470oVn9gIlQFKBx3?=
 =?us-ascii?Q?Hvn3k8ng47oQGhm7DUjstKXvtHfRcRCOLpodzrDYscRSqxW1TI0AfGRSWUHi?=
 =?us-ascii?Q?mWdZ5xP6ObWdbaMiADLuTrSwWf66toKYMtFjFIJdhE3JrWQ+TxNEKObJzVOw?=
 =?us-ascii?Q?9Ecyd1Tg0toZTvDoCLjKGavyqufcdShwXGa+IAS/UHGmywUli8mudntTIKBe?=
 =?us-ascii?Q?ommvkXUGfk02m48gPsEhNCt5RWiZZCl5Aq0l8CzyBps/TtQbfqrmVKNH92sO?=
 =?us-ascii?Q?/+2ZOvg0vp6ocW+RD5wdohdhIKy7DdlN64VBTfmuRdQnqGsY8H6uTSIGsEFX?=
 =?us-ascii?Q?UYgf6bNTd42dtVgaYcFDXTAmvY85LryKy5DRCuJ3elhyNHjd4G4pconi59vl?=
 =?us-ascii?Q?SJ1G7ti6XcocC4ytjmEVxIlTDVI9nEuS29DzlYQFNuhCAf8TuS/81IriFzBc?=
 =?us-ascii?Q?+wLgYLmfYmhyZZR/pvbHdPtXlMr75gC0hJvsj5ED6u4TUB3NMiUaPSHJwKZ6?=
 =?us-ascii?Q?5y+HrTWqOxFKcHQYrOTbLNdVhTPGt6QWFDfrdnYoXA/ibZ0w8Fn4NL/kIuJt?=
 =?us-ascii?Q?HTlFv81J3UsIvz4KnqlJdZmsdaP3qeLA5a9CzMYR19QABulRK7ScI+MqS269?=
 =?us-ascii?Q?NOmzir7l1EgDOvGgVuEZHrGB+LqZx7+vzPJkVF7//JZN02fsmwmg4QSIDweP?=
 =?us-ascii?Q?/P8j/xz07IXTaCmX+jATrSfY0Q4TyzR70J/T7x0YTWE9RdP3BzmR7yP7FP7Q?=
 =?us-ascii?Q?BRcO3KP4oDUHFepBipOQQwDcNqjy8aEDssEP9PTIXPTZPtDYPyzUPgepbBd0?=
 =?us-ascii?Q?GZ7a+Nt9p/rTbZ3vhRgbkt7LrRLx9P0r4XKQw3euTXLHfuenYyG/ol2XRL4E?=
 =?us-ascii?Q?A/31+aP9VK7wRV+FzwrvE+afREaajVVXuekeCcWIf3RbCIkbsrSm3nQ8lBfJ?=
 =?us-ascii?Q?qL+9GA4UO/s2eDVjtlhNRmKTSGJ61epcHgqW66SYJ01wrIQLCWHXqotIqVrS?=
 =?us-ascii?Q?6SpoleX8M9DfCpq27w9dCtG/oZ3NFN7lAKO+j6BCEh6TvABYK93dpxRMM6py?=
 =?us-ascii?Q?gUj1pK16iIeKuX55JMX5/bQlASoiNqo1TiV0R5tJUwSaetLxYXqGRbf3ex/R?=
 =?us-ascii?Q?F4Kv4cM4r21/xCDLiSDyfPmbzfhRL+PoxSY+FKyGMEuoSVSa1LvZhrIwSzCK?=
 =?us-ascii?Q?FRlSRviI12e7w5F/0G/oHewe07AiTEfdbwBLdaDAaWSjbNxbQHvgVDCizjSa?=
 =?us-ascii?Q?U5W1Sz3YVaxcqc/kmyyaIxyQ/bxmevKvfYEVAG0SWKc05Khis4YPQWFdIj9M?=
 =?us-ascii?Q?nTpQxlV4yHUg6BfMkjXGO4A930lggiJzk92OFq0zZbzToTUuA8Tq3LVPdcqP?=
 =?us-ascii?Q?KlSu3QGRvbDIdiEITAvK9evkXXxb5VoUGF0vWZ5egW3npxkZMd1QaXcW+Shq?=
 =?us-ascii?Q?OpzFJZB26d8d0wkTsuxxbnksXDcU7K9iL6SJKbxS2w/DFAx/ZDYi+TabAWDQ?=
 =?us-ascii?Q?191Dzh59PR0PJenBr08+e9JtEEa7haLpnL4svcIwAU+hl7R/nEvm8qiLEcIz?=
 =?us-ascii?Q?0fAyPDMXVSX/MBYaWuEmdlGCnZpTry/gIDTN//+lX0Cw9gQD3kXIG4Ta27fA?=
 =?us-ascii?Q?zQSxkszQ/Aa99nyg4J46rDvPAPGOCDwDhOEDiuuf0527sFl3UpMtwLaYwdg9?=
 =?us-ascii?Q?VF2D55qTCQW/ILc8FFO1msIRjtRs9d6t+vlHGsX64vvvTOWyL9LnVCpgAFYf?=
X-MS-Exchange-AntiSpam-MessageData-1: 40uFvRppYTHXIg==
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b52d3542-9ca2-4287-5687-08df5d32bf72
X-MS-Exchange-CrossTenant-AuthSource: PA3PR04MB11203.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 18:14:25.2688 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Ob6M8Ja8fRuT5QAJZvqGjaR6fE0YptJF0w1vo/XyRyA6v3t/PcDbWSCWhmWWS591lBSrFA9iMLL+n1GPGkCflHv/2TlTu8nfcdPwKwnNxv5fD/xERzEv2yKKMhZ61VIogjbtKu7++gCY+hDNQzw8iQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1PR04MB6813
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-21.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FORGED_SPF_HELO,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,T_SPF_PERMERROR,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Marouene Boubakri <marouene.boubakri@oss.nxp.com>

Add a custodian entry and git tree for the OpenHW Group CORE-V cores,
starting with CVA6 and leaving room for the other cores of the family.

I upstream CVA6 support in OP-TEE, Linux and U-Boot and test it on the
Digilent Genesys 2. I will review and test CORE-V patches and send pull
requests from this tree, which takes them off the RISC-V maintainers'
queue.

Signed-off-by: Marouene Boubakri <marouene.boubakri@oss.nxp.com>
---
Tom, this is a request for a custodian tree; the tree name above is a
proposal. If you agree, I also need the repository created and
maintainer access to the U-Boot project on patchwork.

The paths are added by "riscv: add OpenHW Group CVA6 APU on Digilent
Genesys 2" (v5, reviewed by Raymond Mao), which I would send as the
first pull request from this tree.

Leo, Tim, Yao Zi: Cc'd as RISC-V maintainers and reviewer. This takes
CORE-V patches off your queue; please ack or object.

 MAINTAINERS | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 3fc67d4fc6..eceb58da89 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1568,6 +1568,15 @@ F:	drivers/clk/clk_k210.c
 F:	drivers/pinctrl/pinctrl-k210.c
 F:	include/k210/
 
+RISC-V OPENHW CORE-V
+M:	Marouene Boubakri <marouene.boubakri@oss.nxp.com>
+S:	Maintained
+T:	git https://git.u-boot-project.org/u-boot/custodians/u-boot-corev.git
+F:	arch/riscv/cpu/cva6/
+F:	arch/riscv/dts/cv*a6-*
+N:	openhwgroup
+K:	openhwgroup
+
 RISC-V SPACEMIT
 M:	Yixun Lan <dlan@kernel.org>
 S:	Maintained

base-commit: 357b2ed9f1ea02f24cfc79d8af129b5103f35ee4
-- 
2.43.0

