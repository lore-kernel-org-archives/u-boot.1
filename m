Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 559D3606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 00:19:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=aiucOjWI;
	dkim=pass (2048-bit key, unprotected) header.d=iopsys.eu header.i=@iopsys.eu header.a=rsa-sha256 header.s=selector1 header.b=4nrVDAS4
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 218CB40FB0;
	Thu, 17 Dec 2026 00:19:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id H_qLZomc-Mk4; Thu, 17 Dec 2026 00:19:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6540D40FBB
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797466749;
	b=mfZuDRASOTOI8UZJeoVAb9cHU1q+1dsUffONiB1CPJvd04gIazQLv13+PVAyloyDawum
	 fESqBzekU+M2/8aPr5maeps3qCTqJLIItsqLOSBjhosVEQZYra6XVxewF33WuVZdXf82z
	 7w217htir+D5tpycluWUmaZgL97xrTYlVZ5Wn/w92hO4ZpZGW7FTduG5gLm03LhM32yBr
	 Z/TGPzxekYAQQ5r9vCBecbFTkrE5QJz6qjP1Md78a4J+Tf0vqDdFwm7ZuZ69+t63wXq0K
	 khkCiHJGLi101QYrPPcUT+nC33npmrGxDnhXWjoiO+8QHPMmabEp5R7xYTpw8mUER9g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797466749;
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
	bh=VaRxXDU8XvTj5xIWPsdGjSVnTan4zrw5Wrkf4GBmG2k=;
	b=NdIEQP3gCUDFFvzoZ+F/BH14+YvRU1HWSvM/a0M6MjTmeFeNdVC93Kc8v3RzVkEvp+JS
	 vqk88MsWh5LdaYcEf+nmpFAAh93aD3xn014uRAa0DwGTuQT4jqVYhbbnasZHJp4E1y5bg
	 oYC7FAjIBuHNSomE7Qw3hFlX2Iekm2eWudcEkTH2GTIOozd/IOkHPKKVQaYJUl+sNF+MH
	 vbvZPojKsw2xbb+YbJGEIYcS6Q5vIH6XDPfrWH4JweVc1I+veSZYfzT1gsFyHq6B9KRQV
	 bPUm7ZdzfA+6Xhq6BV1VAooXBjOT5vei8Wile2TzWc7GyuJahyOvln8i78lGbtB91GA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797466749;
	bh=VaRxXDU8XvTj5xIWPsdGjSVnTan4zrw5Wrkf4GBmG2k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=aiucOjWI5wwOMxYryAVnJFWZMtrHWvmVUGvhZ7nqkTchlusroGkWcdzkVvf3corZu
	 HYxHDjwfqnT6UgslgLDJHssJW1miesIUIrG77H3zpR5qTWAyVpG4+PE62srMQ1gNuF
	 H7zoFtq8pO7KKbROWhJP2MC/yQbU5cFXQspJ+kKWhGBdU0c9TJUO2mnzj8n4mrOT0Q
	 9piq5DfMiadZvsfYuu895sej46j2fs1vwT5PnJK/zylb5XUqFzCCOsp4WCr42GK6lw
	 gJJ+dVNNocCayWnvu+UN6G7lIy0ZZnrna+DCnsmec0mxXlmcTL79ptoDF6bX1hheds
	 aDv6Rg0jwYWQQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6540D40FBB;
	Thu, 17 Dec 2026 00:19:08 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id A1EF225C
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 23:48:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 87F38820D6
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 23:48:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CpNiVcreFS8T for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 23:48:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A60B1810CA
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c20f::7"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c20f::7;
 helo=osppr02cu001.outbound.protection.outlook.com;
 envelope-from=mikhail.kshevetskiy@genexis.eu; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=iopsys.eu
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=iopsys.eu header.i=@iopsys.eu header.a=rsa-sha256
 header.s=selector1 header.b=4nrVDAS4
Received: from OSPPR02CU001.outbound.protection.outlook.com
 (mail-norwayeastazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c20f::7])
 by smtp1.osuosl.org (Postfix) with ESMTPS id A60B1810CA
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 23:48:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=iopsys.eu; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VaRxXDU8XvTj5xIWPsdGjSVnTan4zrw5Wrkf4GBmG2k=;
 b=4nrVDAS4lovi1SP0hhQ4MrjSSQ+PSt9nns7YGfEDDG3x9x8xeKaRp3CVgsTSCir6Bg400w2VkfInbyzNlyV+3YKBAllDe/8mFYoRGgiSpcjXCUX2rW3Aq0IOUAkBJELMP8lc+TulozpB93p7Ol7f7g7KYyvPUb8RoBvPUcS3yHxEk+3UUHajox08bCYvDTKT7clc3L16GAwOTvg8z5GxHv5kBcPlP7vjQRt1Kaar6R1tqa8jLwQKVOUbgtbOqnrShKAkx1uuiYyDKO8JMDLJGaCrZEUiXEqexlRRtFdVfKPb40A/FU3lRUaGDl32aX0V5gJywSWsu6Wz81OMpXS/dQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=iopsys.eu;
Received: from DU2PR08MB10037.eurprd08.prod.outlook.com (2603:10a6:10:49a::20)
 by ZR6PR08MB897935.eurprd08.prod.outlook.com with HTTP via P2P;
 Wed, 16 Dec 2026 23:48:48 +0000
Received: from DU2PR08MB10037.eurprd08.prod.outlook.com
 ([fe80::3c7:6d2e:8afe:e4dc]) by DU2PR08MB10037.eurprd08.prod.outlook.com
 ([fe80::3c7:6d2e:8afe:e4dc%3]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 23:48:47 +0000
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
Subject: [PATCH v6 3/9] spi: spi-mem: Create a secondary read operation
Date: Thu, 17 Dec 2026 02:47:36 +0300
Message-ID: <20261216234742.3987624-4-mikhail.kshevetskiy@iopsys.eu>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216234742.3987624-1-mikhail.kshevetskiy@iopsys.eu>
References: <20261216234742.3987624-1-mikhail.kshevetskiy@iopsys.eu>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PN3PR01CA0127.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:c01:bf::17) To DU2PR08MB10037.eurprd08.prod.outlook.com
 (2603:10a6:10:49a::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: DU2PR08MB10037:EE_|ZR6PR08MB897935:EE_
X-MS-PublicTrafficType: Email
client-request-id: 2b034e57-8f0d-445b-8a6c-7e7782e1369f
request-id: e0bb9046-870b-4342-9794-08df5bcf20cf
X-MS-Office365-Filtering-Correlation-Id: e0bb9046-870b-4342-9794-08df5bcf20cf
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|52116014|7416014|376014|1800799024|366016|22082099003|18002099003|921020|38350700014|10067099003|261028144727099003|261021121427099003|261102123227099003|261026140227099003|261022105027099003|261026121527099003|261022075727099003|261009223027099003|6133799003|56012099006|11063799006|5023799004|3023799007;
X-Microsoft-Antispam-Message-Info: syDjtEtveTvplOoDyMWBu0mU5M137vbP7Rck5v64v6OTlmIVjaxf8fs4K5XV0MnrSpKRcRq2hdD8w5XSfqHFUEMZ2DA1izjEZybwyKKYWfSMgyM11tpoUaPBZGXdBKiVGeFLjaPs9eboRk9wRdr+sCLu8NoukzEswVomck19Auf7vHU1W/fkiDruitN90YTedDHCIkvevfQZZbkTzung2nrM95DyogSQloEWMJpyFuH9irfh4dQUHCQ1FH9Bk6XjUK//QWa/7pMUAy+pjDVRuEthAdxZ3qkunAPhJzzl3R1y/9qc56IL328Mm0wmoz0T+O/o8/pDe3Y8/sb+irGNWAVKHmQfccUmJZajx4qbmT/RNDf4RsmVT+u3CxpnJ6/hmPwFn6gAc8j1H2o/2ijBhqorsMmo5MHXpIhaabOFHPkcOsgHS4MUP/ahd7N72GXa8j8FwtKzGY7oJMev/DhImfQVQNq6DuBH7yYqSfXHJUZ0FbsJ/VTSVCBtXiYDB6wQdhGBJFyffGot/W83qIZQoAqjGBBi2VHK3g40kigODPAUVpqza5NjJUQe2n0JZTmZSL1ChRnz9ggVO3JerYkY/4/jyKARglTmn1UrDzWT36uUFqdM8LLrBm+Yc858tgaUJfy1d5HV7/JhhFcv277f4jsiIxHT8bGSaTdTQUgh2Oly7OtoYT+DcFdMjyC8EeAREWHl7cLFJg5mtF1ndCXHkn/Zkhkxab4SqXXHnC9tf1T03VviVJnPmCNdhID8u7T6
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(52116014)(7416014)(376014)(1800799024)(366016)(22082099003)(18002099003)(921020)(38350700014)(10067099003)(261028144727099003)(261021121427099003)(261102123227099003)(261026140227099003)(261022105027099003)(261026121527099003)(261022075727099003)(261009223027099003)(6133799003)(56012099006)(11063799006)(5023799004)(3023799007);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?foKSQPK7zZFSyUeLPY+ndQ9A75LyMkLbo+XMnh78qe+xpEBwwpXbCjVXk2zC?=
 =?us-ascii?Q?lthMOGgnN8pek38fncQkD3OR409bRKHXlK1sH4CFJElsqq2PZg326VYhng4A?=
 =?us-ascii?Q?QnADU99IIIZwGyCt/h5gZmIKFoxBe5kfF0taVVDjwe6M0ed5GZKGeezac/Vq?=
 =?us-ascii?Q?koJLjBOtVKS7YvWp7fyHlB4tSOQT+f71iF8S8O+6sBrYVrhX7WDQo4vfJtnK?=
 =?us-ascii?Q?OMMaNd50Ef/UhV5mVyRuSKS1Fbjd9UHRjseBC9y5xqk+O7CfobFinVc3YRrp?=
 =?us-ascii?Q?PriWPoyyKOoup33wnWO/ANj/goTTcruwFwnFl6aNcneRzuibS4ORA/58uZZb?=
 =?us-ascii?Q?EtzKacmCmJwm3UNiEPLdGJZO4oqCTYsl6bzCqIfw8qAPT/Mi54XHGiDuHqD9?=
 =?us-ascii?Q?OUbs8fl9jKsn802zyndjUOJc689DpoZhb79PQJsaZiu4AF7zetSrkLpGvJ/+?=
 =?us-ascii?Q?YKZxamTQXQWWvDtl4uOlnRfhPF19b3C5nZM52OD95mdfFQrHJoMI6Jmrn7Kh?=
 =?us-ascii?Q?aO5ZTLaxVuOXEeFlRhhhdetAnBhQjDmZJrqtscg3WUqCXQofBeq+JLXhxdTc?=
 =?us-ascii?Q?kWYTEtdHwxjS33wHmI7dyN4Fe/rR8MK0n72iWmkGMz9wTN8Pk+HdtVJ+IBHi?=
 =?us-ascii?Q?WKE4aS9u+WD0qOjI04SaK/WM9fJwNM5zDjrii/9vJ47pXjvDlSd4Dj9DUe+k?=
 =?us-ascii?Q?wOAFXtIzc0HJioY0CtVv/WqDuyF94fsd3ah3BORlxJq9hXH2Gu4A4usIGAwg?=
 =?us-ascii?Q?RocT2+kN2A4jb5NvT5EV4rYOzieEdNIJgzOdspHgtcNDshpiZdfvj/fskwbE?=
 =?us-ascii?Q?HuQwyPM+cpPB1rCBuLbPQY9DM0IIJPVYmNQjNwHmprW5tG28+Kdf+kDzDxwZ?=
 =?us-ascii?Q?lhzDOQtaPtdMIXAO6cUxCxx+oYmEo/hIL+s3pI110eHYDurBvdkjGwRmu9Zx?=
 =?us-ascii?Q?rSttCeQkdwDoebKHncXrYPsjuuM/iqRm51mjTkG18uN48aXjeNAJbsMf2E7w?=
 =?us-ascii?Q?GtOyHJMDnghTkyqNBGHgtzk0JvyfW2J2sfEmGKBfSJ6rV9iXVQO/nDWEHdDV?=
 =?us-ascii?Q?CkBpwuJYecGI87vYxNWsDmeVC4RfdNAN+wWdCgEzpTWDDF4HL2yxuzSZgnWd?=
 =?us-ascii?Q?KuIryk3XegcLjfhyrXe9xf/h2xEUwsEYxIWCJJbBEVUNhXi756L5nn0ioci/?=
 =?us-ascii?Q?YBpYxmNKeLFbWxAAfj/WreqvLWhiCCfzWvQ77agY7t6gXopIgURG4ZUN18q8?=
 =?us-ascii?Q?ip7GHJMBYtyUiL8i3W7A/uYxjVZ89wkUHnWooDvvH+k7XiGynqrOolSQWz+t?=
 =?us-ascii?Q?gEF2qeQOLN3IYQTvt+wIhiZHbjvbphhij+XOKCWMAik6PUkhrNFlKWDdJlTn?=
 =?us-ascii?Q?izoRIKBYbhuyg06dzU0z+UYmNF29ZS8xy9aOfb+6Avn3+nbqQngh9ubrNSe/?=
 =?us-ascii?Q?MCx372OH80KDlfHqPdOTIe77XtKvUi8u4O+hjHDkw+5x+pyMHBQgJuJTN4iD?=
 =?us-ascii?Q?IL9xLSmBFOOWwD3Ay2WLM73sV7LHDs6zGcF1k1PWAHqt5GoPgRNMQh3SdVOM?=
 =?us-ascii?Q?Hj5F+sf//8IcHP2J66ZzQsLK4MZlmdbS4CcP92Rzlhsl1ch+locw9k3EqUZZ?=
 =?us-ascii?Q?Y55JBLGzHEudVwdznCPLlcVnAhPdMp4pXqr+1u6fMpJkVV9wQ2Th7H2uCLEN?=
 =?us-ascii?Q?FZaqnPqNqUU73oI8v1VWQSEEXXIeag/YawaoFaCDYzTPewBlLytRj9WsA49R?=
 =?us-ascii?Q?VZ5k/YXChsVYobK/JFsUXJnk9x64rSA=3D?=
X-OriginatorOrg: iopsys.eu
X-MS-Exchange-CrossTenant-Network-Message-Id: e0bb9046-870b-4342-9794-08df5bcf20cf
X-MS-Exchange-CrossTenant-AuthSource: DU2PR08MB10037.eurprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 23:48:47.7670 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8d891be1-7bce-4216-9a99-bee9de02ba58
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: qgC8QtZsC5OS+SseMP+M2eeNsetLSlPtAIYgMuje8gjnJks5N2MsK/mIZRygkmn/Pon8ljaNnDtEjY0DE+Y+XiIJ9b4C6VUXtTULWtPu3kU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: ZR6PR08MB897935
X-Mailman-Approved-At: Thu, 17 Dec 2026 00:19:00 +0000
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

From: Miquel Raynal <miquel.raynal@bootlin.com>

In some situations, direct mappings may need to use different
operation templates.

For instance, when enabling continuous reads, Winbond SPI NANDs no
longer expect address cycles because they would be ignoring them
otherwise. Hence, right after the command opcode, they start counting
dummy cycles, followed by the data cycles as usual.

This breaks the assumptions of "reads from cache" always being done
identically once the best variant has been picked up, across the
lifetime of the system.

In order to support this feature, we must give direct mapping more than
a single operation template to use, in order to switch to using
secondary operations upon request by the upper layer.

Create the concept of optional secondary operation template, which may
or may not be fulfilled by the SPI NAND and SPI NOR cores. If the
underlying SPI controller does not leverage any kind of direct mapping
acceleration, the feature has no impact and can be freely
used. Otherwise, the controller driver needs to opt-in for using this
feature, if supported.

The condition checked to know whether a secondary operation has been
provided or not is to look for a non zero opcode to limit the creation
of extra variables. In practice, the opcode 0x00 exist, but is not
related to any cache related operation.

Acked-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Miquel Raynal <miquel.raynal@bootlin.com>
[Linux commit: 6f96f2fa152518d93ffeedbea781db50aef7f7dc]
Signed-off-by: Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>
Reviewed-by: Frieder Schrempf <frieder.schrempf@kontron.de>
---
 drivers/spi/spi-mem.c | 17 +++++++++++++++++
 include/spi-mem.h     |  5 +++++
 2 files changed, 22 insertions(+)

diff --git a/drivers/spi/spi-mem.c b/drivers/spi/spi-mem.c
index 667674c5f01..527d5e67aa7 100644
--- a/drivers/spi/spi-mem.c
+++ b/drivers/spi/spi-mem.c
@@ -640,6 +640,23 @@ spi_mem_dirmap_create(struct spi_slave *slave,
 	if (info->primary_op_tmpl.data.dir == SPI_MEM_NO_DATA)
 		return ERR_PTR(-EINVAL);
 
+	/* Apply similar constraints to the secondary template */
+	if (info->secondary_op_tmpl.cmd.opcode) {
+		if (!info->secondary_op_tmpl.addr.nbytes ||
+		    info->secondary_op_tmpl.addr.nbytes > 8)
+			return ERR_PTR(-EINVAL);
+
+		if (info->secondary_op_tmpl.data.dir == SPI_MEM_NO_DATA)
+			return ERR_PTR(-EINVAL);
+
+		if (!spi_mem_supports_op(slave, &info->secondary_op_tmpl))
+			return ERR_PTR(-EOPNOTSUPP);
+
+		if (ops->mem_ops && ops->mem_ops->dirmap_create &&
+		    !spi_mem_controller_is_capable(ops, secondary_op_tmpl))
+			return ERR_PTR(-EOPNOTSUPP);
+	}
+
 	desc = kzalloc(sizeof(*desc), GFP_KERNEL);
 	if (!desc)
 		return ERR_PTR(-ENOMEM);
diff --git a/include/spi-mem.h b/include/spi-mem.h
index 81166492da2..08d854b1e52 100644
--- a/include/spi-mem.h
+++ b/include/spi-mem.h
@@ -201,6 +201,8 @@ struct spi_mem_op {
  * struct spi_mem_dirmap_info - Direct mapping information
  * @op_tmpl: operation template that should be used by the direct mapping when
  *	     the memory device is accessed
+ * @secondary_op_tmpl: secondary template, may be used as an alternative to the
+ *                     primary template (decided by the upper layer)
  * @offset: absolute offset this direct mapping is pointing to
  * @length: length in byte of this direct mapping
  *
@@ -213,6 +215,7 @@ struct spi_mem_op {
 struct spi_mem_dirmap_info {
 	struct spi_mem_op *op_tmpl;
 	struct spi_mem_op primary_op_tmpl;
+	struct spi_mem_op secondary_op_tmpl;
 	u64 offset;
 	u64 length;
 };
@@ -338,11 +341,13 @@ struct spi_controller_mem_ops {
  * @ecc: Supports operations with error correction
  * @swap16: Supports swapping bytes on a 16 bit boundary when configured in
  *          Octal DTR
+ * @secondary_op_tmpl: Supports leveraging a secondary memory operation template
  */
 struct spi_controller_mem_caps {
 	bool dtr;
 	bool ecc;
 	bool swap16;
+	bool secondary_op_tmpl;
 };
 
 #define spi_mem_controller_is_capable(spi_ops, cap)	\
-- 
2.53.0

