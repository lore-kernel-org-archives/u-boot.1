Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3756606A32D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 13:33:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=dPwMrsmg;
	dkim=pass (2048-bit key, unprotected) header.d=iopsys.eu header.i=@iopsys.eu header.a=rsa-sha256 header.s=selector1 header.b=Q5+w1BF2
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id B10BB822A4;
	Thu, 17 Dec 2026 13:33:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sU0qLQSox2h5; Thu, 17 Dec 2026 13:33:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org DB67E8229F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797514398;
	b=iv0cJJEJg4eYpeycKW/1dKBYO+m7X6kFoekIMD6xhq2AuvITm0EAdTJElLu4ry3NxRbv
	 Rm9M8WCI+ZZ5KE2U1HbmxHxY7ssMZnA1HYYvll1zpOQIerftwN6CfvBkTuAffcaIT20Cb
	 b56HeSbXbjKRZ6p1At0Zguv/y+FMy/Xcj8tJxncAn0Eq+G9UmtaosZxiZHBf1+8TwTMEi
	 9MX1zdYCttY7R6hx9bp3v/sAHS8W4a2+xNyof7emLNyWb69hx1x/dd31vDkV07w/vCcwX
	 THe11mtTewq+v8FJFywpTkMGfzomf3AcCUPumOwGYPDkuPmnNJ/N7GyIFil4DwySrSA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797514398;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=/BTT/j6mn2X3QUa0XQH+8OlFNsj4n11qSw1ij8wJ4i4=;
	b=G3nrC4L969s2r5yVjIbtQ7Q3psq31QUCEbjvCltSUpVIsOx/n4mYLRTnwxkVOsDGbSoZ
	 eKUsLvi6Nr8UWYAxS6nQYiiInLMp6we/mu9dgGDXRVp7n+eDhQTl4xr0aRvy00t2UPfhF
	 svAhujsoID58JkSKyzQsFUAm55IgRegByNtjA8iuIMn2D8t28bdgiQmjaMa91GtexD7KX
	 HXlC167q8Fg3yZB452G2Z7cgQWi94kcDAYmANEa4qTm7imBPWmwVVbZ1JundHx5YvFSgK
	 ZdF+6DzjoNl+d+/DErtwURyYVNhx1Db72oXRk4FDcJCxmIn0AlzI9VxtWtedsui9+ZA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797514398;
	bh=/BTT/j6mn2X3QUa0XQH+8OlFNsj4n11qSw1ij8wJ4i4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=dPwMrsmg8NGLn8RUBo1Zcg2FApA1qO3M79VLn8GmBZZwXiJNpJjoPoxsyUz+/LOI5
	 tKzyT6SJUWewuWaB8DcNLqhU4ZzVLkSGCsArfhJwSrYhy48KGr7FXPLlNqE+tMkfYq
	 NCe2GkMheoALrqZ0yA50DwZTUwqMtTF7mgESkq/SGpGmgvTwX5Q+jWgHkCac+pGJh5
	 s3ETlNH/i9O+gMzz7Kf4hrrSN668Pm7w4FPt87Pnu+I1eElLmVLBZXVjLzZM9577Rh
	 ltMyO79gamfWZKQpysqHwULEaAvSI473y6RXBCPIko1HZl6CGLa0UYjLQp7BkhzitG
	 3gajkagJCBdUg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id DB67E8229F;
	Thu, 17 Dec 2026 13:33:17 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 6CCDAE5C
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 10:16:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 5E5B040F84
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 10:16:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VhXENdJQwv_f for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 10:16:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7DE6740F81
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c201::3"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c201::3;
 helo=as8pr04cu009.outbound.protection.outlook.com;
 envelope-from=mikhail.kshevetskiy@genexis.eu; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=iopsys.eu
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=iopsys.eu header.i=@iopsys.eu header.a=rsa-sha256
 header.s=selector1 header.b=Q5+w1BF2
Received: from AS8PR04CU009.outbound.protection.outlook.com
 (mail-westeuropeazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c201::3])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 7DE6740F81
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 10:16:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=iopsys.eu; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/BTT/j6mn2X3QUa0XQH+8OlFNsj4n11qSw1ij8wJ4i4=;
 b=Q5+w1BF25jsZAviLTF5DYGZ6pBawjv5lg3edR7GhLwrsZ51SOMPW4YSZF8KVUXtbltez8adZgV3TPgqzlVOYrEqOGnf/X0soha81/lOozxKqF9PV6wx5z4tQ5n+dEc6+ZRZ04LTP8JryWMb9n0q2NcubFK+CE9s20cdGV2i/AR3q6C8Jwu4MJfGqI3K76ikeeJZY0EP/V/HXMMB/uPyHzXUskyoQAxC4Is7f6MnehTGl7q3PzDy8/ByaNrOhL9mYwoYV34LGvMuVF00v8OhcPifwOKZQAyIwCGmzVgJV7xrmfUNlwWS3nRIiAp+QpgezL7BGvc4OLoEocpjwvwcycQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=iopsys.eu;
Received: from DU2PR08MB10037.eurprd08.prod.outlook.com (2603:10a6:10:49a::20)
 by PR3PR08MB5641.eurprd08.prod.outlook.com with HTTP via P2P;
 Thu, 17 Dec 2026 10:16:13 +0000
Received: from DU2PR08MB10037.eurprd08.prod.outlook.com
 ([fe80::3c7:6d2e:8afe:e4dc]) by DU2PR08MB10037.eurprd08.prod.outlook.com
 ([fe80::3c7:6d2e:8afe:e4dc%3]) with mapi id 15.21.0709.015; Thu, 17 Dec 2026
 10:16:13 +0000
From: Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>
To: Tom Rini <trini@konsulko.com>,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Michael Trimarchi <michael@amarulasolutions.com>,
 Frieder Schrempf <frieder.schrempf@kontron.de>,
 Vignesh R <vigneshr@ti.com>,
 Takahiro Kuwano <takahiro.kuwano@infineon.com>,
 Christian Marangi <ansuelsmth@gmail.com>,
 Stefano Babic <sbabic@nabladev.com>, Fabio Estevam <festevam@gmail.com>,
 "NXP i.MX U-Boot Team" <uboot-imx@nxp.com>,
 Chin-Ting Kuo <chin-ting_kuo@aspeedtech.com>,
 =?UTF-8?q?C=C3=A9dric=20Le=20Goater?= <clg@kaod.org>,
 Aspeed BMC SW team <BMC-SW@aspeedtech.com>,
 Ryan Chen <ryan_chen@aspeedtech.com>,
 Chia-Wei Wang <chiawei_wang@aspeedtech.com>, Joel Stanley <joel@jms.id.au>,
 Daniel Golle <daniel@makrotopia.org>, Aleksei Sviridkin <f@lex.la>,
 Zunyi Hu <roberhu001@163.com>, Mark Brown <broonie@kernel.org>,
 Miquel Raynal <miquel.raynal@bootlin.com>,
 Raymond Mao <raymond.mao@riscstar.com>, Alexander Koch <akoch@initse.com>,
 Yuho Choi <oss.patchbox@gmail.com>, Michal Simek <michal.simek@amd.com>,
 Akshay Belsare <akshay.belsare@amd.com>,
 Padmarao Begari <padmarao.begari@amd.com>, Peng Fan <peng.fan@nxp.com>,
 Cooper Huang <cooper_huang@aspeedtech.com>,
 Quentin Schulz <quentin.schulz@cherry.de>,
 Boon Khai Ng <boon.khai.ng@altera.com>, Cole Munz <Munzzyy1@proton.me>,
 u-boot@lists.u-boot-project.org
Cc: Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>
Subject: [PATCH v7 6/9] spi: cadence-qspi: Prevent SPI NAND continuous reads
Date: Thu, 17 Dec 2026 13:15:44 +0300
Message-ID: <20261217101547.4063930-7-mikhail.kshevetskiy@iopsys.eu>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217101547.4063930-1-mikhail.kshevetskiy@iopsys.eu>
References: <20261217101547.4063930-1-mikhail.kshevetskiy@iopsys.eu>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: AM0P190CA0001.EURP190.PROD.OUTLOOK.COM
 (2603:10a6:208:190::11) To DU2PR08MB10037.eurprd08.prod.outlook.com
 (2603:10a6:10:49a::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: DU2PR08MB10037:EE_|PR3PR08MB5641:EE_
X-MS-PublicTrafficType: Email
client-request-id: 68098bde-0fc6-4447-a2e1-69c942ce3a93
request-id: 69fcff27-26e5-4ffa-3966-08df5c26c766
X-MS-Office365-Filtering-Correlation-Id: 69fcff27-26e5-4ffa-3966-08df5c26c766
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|7416014|376014|23010399003|1800799024|52116014|5023799004|56012099006|11063799006|261009223327099003|261009221227099003|261009221727099003|261009223027099003|261009220027099003|6133799003|921020|18002099003|22082099003|261022075727099003|261028144727099003|261026140227099003|261102123227099003|261026121527099003|261021121427099003|38350700014|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: lDfrnw/EPwmxFsHmI2nLjF/qqBt8bxcYeTUpMj8ZT4zFPBEqYaGgt09MMdTHYrSBp9i/6mooo0Q8nM2XqB1cnNmIF4jgaEpz+2fO847En9ceQdpUNf1F4cJoVrjEr7rP34afb3WL3dTzjOU80Wr2KXMqHsyvFq06Mn5o4p0tN1PcWQO9WeOcPoUTi+3XEjy4IYqUE6VAU8SqQ2ZN8g/v3GRm6JoQ6zcDytu7Dr4GMfLFVlYLgULOkqSaX6360W+lMuyklnZ3PfLlfXt5u+HVkN1NmHgJwz21uoaKKfGgbJPgtvzFzeJU43y1Xnr0PzlGhN86YiTtruShSkpVNhpetHIrfEWTAOd/e+FyFaxon92HU4bTVMb7gFyxC7QcDQd+WKf5DZ8eeCuybkNta+l4Me10LDU7tLhdzJrY9fKYWnb/KS/4ulVp/6kNrZE0Ti5b6mXiOnMp1ABwWthTt0n+yan9gWPDLAMh7qQaAKLK8fKld7coctLuK4pckSCjSV9Di6Q3W6CuVPaGRLmp0/zYXQcbdqCOoLiMXiAIZOZx19iYy7qgBHmWsCKttKP1CreECf+VA2pvKnsMpWRoeptbEbLVLZ8/BwrYPjs0huVUxshqZJt+ET7FEVBkJFNiSaoN+w7s/D7RRnyYpO9RxtYMVgdH+Ee96Fh37wUzav4Z/wIcr1bOn17yB/AP87ulw/3cHCfAXP7X3j4X78UYNAO/XMKFEOYmfVUkTFlpleqb8Le+bDJjtA7GgotBir52RKUx
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(7416014)(376014)(23010399003)(1800799024)(52116014)(5023799004)(56012099006)(11063799006)(261009223327099003)(261009221227099003)(261009221727099003)(261009223027099003)(261009220027099003)(6133799003)(921020)(18002099003)(22082099003)(261022075727099003)(261028144727099003)(261026140227099003)(261102123227099003)(261026121527099003)(261021121427099003)(38350700014)(261022105027099003)(10067099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?f9mzIMHruRjRluL5LxnFcx9ilrs3mx8BivWdn9v0PjjZKBL9VKDqykD4O2ZI?=
 =?us-ascii?Q?kBDohxMOnHDnM8YaXcwsYC3gFYlbk4WjcIuKKJPQtgPIp7IDytBN+UHHqk2Q?=
 =?us-ascii?Q?We8crTBxItrFC2TGIniMV+04qMsiRMlQT4JDB9T505GGHnVXDIg0FpNfVe+O?=
 =?us-ascii?Q?mJAO7jPlChIzbJAsH79uZ6b4Bz+V3d+X4vfAvZAeNSjZVNTiYa9FMCv4ZUPE?=
 =?us-ascii?Q?ETSEbAsUKpsP0n5aAm3FGQiRN/bk66NmMRhZcJJLMKhB+nY880i/IYWQ7Z7u?=
 =?us-ascii?Q?dmtb8+/kk8PqHnw2glXy0M2NwtDzd0GVWLlowh7uQIXEgzL70+ghTUHAqZXl?=
 =?us-ascii?Q?8xtWK9e0kp99mr1fmbQ/VPDTtVSya4RO7mUqNFai6gWLaVEQTxs/j57yY12s?=
 =?us-ascii?Q?lPvtJ0gsOoDbrOzg7pnPB/2HOVr8z0tBLpDbzqS24hJ9JJfEKqQDkmanT800?=
 =?us-ascii?Q?ufHiPzOiWSmquQvOIqrYrrqXrEwFArCDcuRQnQUNh6+yw9R5VmHEy/JQUSTR?=
 =?us-ascii?Q?9kWZgY1pow6gpzAUkNtqnjB7bt5v5KDsJIevXD60XWNoIlLdRxCTWM0LmCzf?=
 =?us-ascii?Q?zIZ5MRpNLtyl31590aygK0eur7VuCd73Qg31CIwm3BAjUIUHMp1JLTkEnIsR?=
 =?us-ascii?Q?8vnKt9r2JRF9IKN54PzFnM7TmM209ZocvQPE/yGyCxvLj9vUF1oQywIb1KzP?=
 =?us-ascii?Q?e02gJEwxokSt8tTI6Ldq9CgaVdAmUsySazb8O4R2duA8UZdxTkhV8U9GhkYQ?=
 =?us-ascii?Q?T/636fZaqquqxtOnHQFfDIR3zTj15ey4d5W2j5YjDJL0ZSbhxWUJse1rmoV5?=
 =?us-ascii?Q?00eEQyWNL2iDCgcJLvFxPgcPNSvI57nvnYycmLd1bxi3jLxea7nGHvRlWjsQ?=
 =?us-ascii?Q?EFVxlALatZPOSP9tow9b4rGn6UZ/2rP+HawtK2rrXruxvIo2opuYG4jEvWeq?=
 =?us-ascii?Q?6E3Udra9DT6jSLIa3Ptf8U62QlRBXbeRFulFcFh5gr2NglWp836AnJ8WyhsU?=
 =?us-ascii?Q?JoDTP8D6ajtS1+Hn/CcH11iuFm2dsjJOlZ56mAh+vWYyynangPLgl1jhWtbF?=
 =?us-ascii?Q?ffm81fGQK9rQPC+Sa5LGJVor3YCGqg31elKB1IaeqOhz3bmjBt9X64ySsQjY?=
 =?us-ascii?Q?grIgxxFZohp/BKW5Meg6tRQ+8/Gxnvf8QxL7Qv1VG+Pqo/dAA83Ttac3CG0N?=
 =?us-ascii?Q?x8FqsZ54cyHDk9xe8gK9LqPSTRLIuuyD0UZO6dP4zQDG7v4Xc54s7pB6otDL?=
 =?us-ascii?Q?HyBKhp3ZY4q1X7Z3+c2WGidMUylcm2sx2nKg9q1sfu86XBq0DZZ0pEUBMkEI?=
 =?us-ascii?Q?8tJFL01ZZFbzSdTkoRdtzLHbqWh4CTKr5/KBOsoN41UbvXokPNfWM3yZHkcE?=
 =?us-ascii?Q?6xGjnphGuYCHOivIQlLSXEop8wLjtnStCGM3AhPrPaCtu0WHpbLb2EX7rAgh?=
 =?us-ascii?Q?U56WA6Iq32WLRVnIkf/DYNfmq2kDTEfUrDy23hylx6A7OxR+KUvZjufhM0ev?=
 =?us-ascii?Q?By76HyNtmZ11jAqTd23Elq68uS+8DT5o4pv4AcvXI5H0xL8Z853I+FVNLYwp?=
 =?us-ascii?Q?6KU9u28gfb4AgtF6FGBoLujIC6bT+FrPvjM8z/VayJ1EpNfChy0aLM/eUdta?=
 =?us-ascii?Q?W3JuspbeKuKGx5n0/Sk7GxwTFNzYTYXi+UQtahN2REioNmhfhwKhEfG8Xgcz?=
 =?us-ascii?Q?QEjumT666a1qqUzNzGx1AMZ5bJ+Bi9C3cSti/97vaHvdGQO8LW0aDNtJcFFt?=
 =?us-ascii?Q?t2+3fANk3CQWYEWIO6FIfugBg3CnQ5o=3D?=
X-OriginatorOrg: iopsys.eu
X-MS-Exchange-CrossTenant-Network-Message-Id: 69fcff27-26e5-4ffa-3966-08df5c26c766
X-MS-Exchange-CrossTenant-AuthSource: DU2PR08MB10037.eurprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 10:16:13.5633 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8d891be1-7bce-4216-9a99-bee9de02ba58
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: JRfcsk5iD6Lli6A5lZPBi+yU3f8CRIqeieJeU30g80h1hTA50kWTIScz39nolZofDiHt+I9dYVJgkdyVPR8hkccE5a3UXHPntvp9M21dZBM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PR3PR08MB5641
X-Mailman-Approved-At: Thu, 17 Dec 2026 13:32:37 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

TI AM62Ax errata i2351, entitled "OSPI: Direct Access Controller (DAC)
does not support Continuous Read mode with NAND Flash", explains that
the CS can be deasserted almost at any time during a transfer (basically
there is an interconnect arbitration every 1023 byte). This is an
expected internal behaviour of the controller, but this leads to
spurious CS deasserts. These are totally forbidden during SPI NAND
continuous read transfers, because they indicate an end of transfer and
the continuous read is then stopped on the flash side.

This patch will disable continuous read transfers for all cadence-qspi
controllers for safety reasons.

Based on linux commit 3716c71d1c7783c6d731092403eb9f44c2a3a995
("spi: cadence-qspi: Prevent SPI NAND continuous reads")

Signed-off-by: Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>
Reviewed-by: Frieder Schrempf <frieder.schrempf@kontron.de>
---
 drivers/spi/cadence_qspi.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/spi/cadence_qspi.c b/drivers/spi/cadence_qspi.c
index c3be4b1edb2..02e67ccf73c 100644
--- a/drivers/spi/cadence_qspi.c
+++ b/drivers/spi/cadence_qspi.c
@@ -471,6 +471,14 @@ static const struct spi_controller_mem_ops cadence_spi_mem_ops = {
 
 static const struct spi_controller_mem_caps cadence_spi_mem_caps = {
 	.dtr = true,
+	/*
+	 * Some cadence quadspi controller is capable of deasserting
+	 * the CS automatically whenever a too long period of time
+	 * without any data to transfer elapses.
+	 *
+	 * Thus, set 'no_cs_assertion' to true for safety.
+	 */
+	.no_cs_assertion = true,
 };
 
 static const struct dm_spi_ops cadence_spi_ops = {
-- 
2.53.0

