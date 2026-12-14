Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69D0C606A31D
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 03:34:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=WsmrKNU0;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=F4ASmQ2Z
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4462940B06;
	Mon, 14 Dec 2026 03:34:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JuaRJarFG9T3; Mon, 14 Dec 2026 03:34:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8B3C540A77
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797219283;
	b=ijJpq+euY3iSZeVOP/rAHVEp3HNGGls5iRS/IRs7coDygMt5shTO7mePLN9fB2Ew4joV
	 skKcQejXmF/yjauKRexX80exDt2H3h7hIADsiaqZnMHkB7NNCnKicm99h44LNBontVzLK
	 0WDQEVgVlAs7tIVgy7yO4UN/dM4v31uPXVfCG7myPhG/q3uMDaean13xuO3wnKwZ0ocQs
	 Rq3XzTFr4GUAAyQfl1RR2hypoL1BAXDN1fFEe+34TCOtz1IXsHn3tAQhtF49XQKACT63g
	 UNBcVt/lnadq4U/7TTPAaPMwg3+XZSybHUGmbKVua7cKlq6x50Trh+djoMINH2JEzRA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797219283;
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
	bh=WHzeWIJUVET1HTaU0sPu1os2IWW5fR+7utehfbKsi9k=;
	b=RgEpP26NcoieMRjbN3TT7zUXHq0337lOahKak42Kq9U9iSfB57j8zJgC0q1Erkw7dboD
	 QZ0Zj4+lFCSCqYcBWRgn2dftOBahJ1RDNK5wkeNItJOL5oHbgTJuJbsUA9M5VNqzJfx1J
	 BlnjxGBP1CbOfs2bNM9zFUBoRIQPJ9eV/FEZPDwveNRLakm9uqraTqOgWpZ9imvINAwLJ
	 IieJqKtrW8PQKWrETTipeextodCgBpUQGRrXkasZuUHd7LMYP70frytUowLUn0coD2bQv
	 ZFnIDMCErM1lQ8iCjQxbhMey2CgIW2+39hQ6bEUueWOyusnBK9bLGT4kNUiq59CAV+g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797219283;
	bh=WHzeWIJUVET1HTaU0sPu1os2IWW5fR+7utehfbKsi9k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=WsmrKNU0DBSTDhXbPGPYmxbldPBWheOqA8sL0mfuFrXegb01AjzoBi8VgzbHFbkxD
	 k9Ce0Kz0e8aysrHhIk2We+OTwMRE3MZMIICh6Wq/8ow2ShmSMDMet3w+q/630TM/l/
	 cM1xDMDHSEIGDRqUr2MLDwKcK+Fr+cMV9jE8JEKPl/P9p2Y3kCOLph7vhaFMUuaGgU
	 NvkxclTseODfQOFlhY9XCi59cLgLaD1a2iMKm5v5yO/pC0Jy+rVCgpQEQgpuVZ4TY3
	 eyIUld1ww7VTblxSDlD8xkYqez8kI1xGliut7MLpRbMddA/Gditci6Dq+NF7OQS9mn
	 iozXjFVtmiISQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8B3C540A77;
	Mon, 14 Dec 2026 03:34:43 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id C7D7D25E
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 03:34:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id BA37F80E59
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 03:34:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id K3fqiWt6235u for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 03:34:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org BF6FD80E57
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c201::1"
Received-SPF: Permerror (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c201::1;
 helo=am0pr83cu005.outbound.protection.outlook.com;
 envelope-from=ye.li@oss.nxp.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com
 header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=F4ASmQ2Z
Received: from AM0PR83CU005.outbound.protection.outlook.com
 (mail-westeuropeazlp170100001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c201::1])
 by smtp1.osuosl.org (Postfix) with ESMTPS id BF6FD80E57
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 03:34:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com; 
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WHzeWIJUVET1HTaU0sPu1os2IWW5fR+7utehfbKsi9k=;
 b=F4ASmQ2ZIisYzrroyi+SJJyaVPcARhfqDip+v4wofJXX69/Ek0zFR0bQevsT+ErWAwdUBOMn9FiUr9GlUkqe583rhHlBgGekFix5YR5tA7By4Vje/hUr87GEo1PDv5j9IXiklXvhQ4iwE2j/Umr2nMhOgkcvco1NKEj709IH+MZdlZJeH5l54M2eBjNBhruFaCfDBfui7Vs3vBs1dFrhtjoGXycLgteIAd1icfG2XnAzo2dvM8kVHyD46H476XjXei3QlH3YyoWJYJ6vLvztH0FSuCUY9UCH+bl3JHQNL1gvvu2OSCAxQ+obQL8GMrnK6hKrwNfWEB/84mLbAn2ljQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AM0PR04MB5121.eurprd04.prod.outlook.com (2603:10a6:208:c1::16)
 by CPJPR04MB504416.eurprd04.prod.outlook.com with HTTP via P2P;
 Mon, 14 Dec 2026 03:34:36 +0000
Received: from AM0PR04MB5121.eurprd04.prod.outlook.com
 ([fe80::da59:a278:1b1a:4592]) by AM0PR04MB5121.eurprd04.prod.outlook.com
 ([fe80::da59:a278:1b1a:4592%5]) with mapi id 15.21.0709.005; Mon, 14 Dec 2026
 03:34:36 +0000
From: ye.li@oss.nxp.com
To: festevam@gmail.com,
	u-boot@lists.u-boot-project.org,
	peng.fan@nxp.com
Cc: uboot-imx@nxp.com, alice.guo@nxp.com, ye.li@nxp.com, carlos.song@nxp.com
Subject: [PATCH v2 4/4] board: nxp: imx95_evk: Enable LPISPI driver and sspi
 command
Date: Mon, 14 Dec 2026 11:39:34 +0800
Message-Id: <20261214033934.1632243-4-ye.li@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261214033934.1632243-1-ye.li@oss.nxp.com>
References: <20261214033934.1632243-1-ye.li@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2PR01CA0034.apcprd01.prod.exchangelabs.com
 (2603:1096:4:192::9) To AM0PR04MB5121.eurprd04.prod.outlook.com
 (2603:10a6:208:c1::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM0PR04MB5121:EE_|CPJPR04MB504416:EE_
X-MS-PublicTrafficType: Email
client-request-id: bd08f9f4-3e48-483c-ac66-3608da8e56df
request-id: c1e1dd71-3b57-4b42-356e-08df59932d4a
X-MS-Office365-Filtering-Correlation-Id: c1e1dd71-3b57-4b42-356e-08df59932d4a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|19092799006|23010399003|1800799024|11063799006|56012099006|18002099003|22082099003|261102123227099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: buiBVN3Y5yVrRUXMx1S5KwGkkvHTDRsN90uqnHR+W8OrKQa12ncZ/Ac5JY0i1M6iKAW6g7pyW/BnjbvnkZa2Wf0LGFgOIEub2ejEq+Z7xibQvhgwb1sTivU5N0dyw1wxIyRrCKhpTOxeFUXFX0OGhOuax5ua/Q5LOxbbIRVwEOqHR0n9R8d3pTdMYa56K5HnHwdyEb7mwFdTV1TWsXsuXdr+tuBswtLLblSssgdPoODxSnU43PUCD7DZVd7fDe8+sleWXwIz+1CXK7V3AjDdkhaqU9/D6HL91r8XyEg5n2EXSXbUdsvtRIBx5L7FFOXu7gSpPdT+iajtlrRWuS55Srn+ZKL0hu2TmrKXIRc/PPbpKfWkCiiMm7uk8/ValYi1BdWXHRNI21FlL8ZvfztQE8pCSCRzezKu7HE829Ew3TZ8Hns5Ycf9wd/QL0HM2lUt1AAyNkT1z6Kgnz2GNdVyZf/bwJ0k4HITp2fUAR1TClovlrbTZeIpfZ3k1YKsV9beu7HO+Lqjg3MSymMlc0b/C0Z8hzAZitEfwOHq5kLniXytZWbKCx4osURJpotU7F63aqqZGcxF/YeC13votQ+aCyZFx4EFFc3NCW4Ug/tOM+mRXeTBymFA8OKzN34b0fXVb3Pe/pwLVf1V3HIdSn2dZ87NvE4uiNdC+HITgEiwp5s=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(19092799006)(23010399003)(1800799024)(11063799006)(56012099006)(18002099003)(22082099003)(261102123227099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?PTvVwoiypU3XZeRC+4V/nrdMj7Q8OkBWrCULBIYqyV9LN152kro27fjyE4jU?=
 =?us-ascii?Q?I96R2+M2BxnjE+/if47Erw4f+T54EwPL5tZy9fIxjrDi7QAECK6od62maENl?=
 =?us-ascii?Q?N9P/bmCHz5MwDG8neAYF8tBuDnmANv3X5kxUTMjRndRkcji/OFxobSB/lvzV?=
 =?us-ascii?Q?cY5UNdK4WbdKCG69vWE6n23l4uWIzCVbB8lbpT5VpwuPqgSsjkCzAGTYy9F7?=
 =?us-ascii?Q?42JV6Ct+DcfNIVwlCYoEKMoTm3ae7R7kbeAHQDvH5eKP4f7PCqucbXlSreUH?=
 =?us-ascii?Q?ivfzcznV1bNp/mTmB46RRvIo5GtnF0639wak3NOrDf6jB8FKY4GYbC8RMk5I?=
 =?us-ascii?Q?XnwAUSbvPbR2nJpwZPLRIGJwV2ndn1vNGDXuVIS1EKsBG7RKn4G2NoIfUw3q?=
 =?us-ascii?Q?kxeOquL7BYS4b2g4lNxxnZM9EkGDct7RPzvPwIEh5OAZsR6DdeL1Mrrveb/H?=
 =?us-ascii?Q?CIDMfFdRLOMmHzPG9oR6qbiTiRK/98UkpT+zkZaoxQDEIcGO3S+HgybGUq3Y?=
 =?us-ascii?Q?effCFXSaVMQOwBRYedFg1Qib/aSPhwI4vTyvkbOYwbxVJeZMa0k2JoW9Ecqd?=
 =?us-ascii?Q?7ce56VCEJmL8cG3VgZvtEeZ2HQPGO7e/Svvwng+15BL8tsIbP4bfgFS7E0kn?=
 =?us-ascii?Q?6RgofhhkuPUtZSgO3+DggT7cPuDRht/Cj0wyG4OVeB0ok6b4Vc/JT7VB+G1T?=
 =?us-ascii?Q?Vx0j2ypITehvGotF4xjDx0Dn6KHhLFBHJaVekzWtT7Y1HbCt5JiJRCNkVJZN?=
 =?us-ascii?Q?2lHaCf5qZrfCkctfd4ebvjP6mnaaYrRQEKwoP8y5ujyqJCBqVYdxPtaW+fuQ?=
 =?us-ascii?Q?06XTVS3Pi5XOllJSPT+Rxl/rk4tLnAG/9wwWWbkhwzqjHkOAOIWLCJGbTCA+?=
 =?us-ascii?Q?5FZzBpAP7wDXQb/MbgZxqIC+Ml6dUCrHoSBcL8lCDUToShppjs7otVps5Sk6?=
 =?us-ascii?Q?SnI+PrBsMS7/71eK2fDO4w4cI60sILvZl5FNle9IsM3gx/V0DXVk2AJwqsTd?=
 =?us-ascii?Q?dCrE3yDnDSbEFZE1CS6dy2kYjYVcCslTd6UwSmX3PGj0cFEGClp9dtAt1KFd?=
 =?us-ascii?Q?fQWOGqldXm1SHIcp9DyODNT4wiBh6BJsD0/wJNqXzLeUzxTIeMGLEvLcdCIS?=
 =?us-ascii?Q?wh9+fdZVe7F35xTiLRLNYDmwPdr+6Ifz3Y11cNxkebxBLQAqBw8m3ArQo9fq?=
 =?us-ascii?Q?DFYyQ0aDJl6GshZIj4+fDOG8F3SiL0Ia7VOVOt0pFJ6mCQqIzeSN4hnFaqZf?=
 =?us-ascii?Q?4+lqIlCtW3uv/VKyq28XZlvw+E+B7C0AODw74iylK7uBi4nbYtw3PZ6U50h4?=
 =?us-ascii?Q?Y40iaotnBhOdMC1IbOVB/ytcSODHnHE5lNcK/XVM6XMH5vZpuSDmM4kDXOS/?=
 =?us-ascii?Q?5Tq7D3WPsaM8qkEkuM8pCsNwxnVn6Ad698bNcbAiZ4PPZtaoBUneAjoReGw6?=
 =?us-ascii?Q?kXuI+h2xdJHa2XNQcLtcpFBZCon3gTEHRVt/UnyZjGIPMte+o6xnZKBtsF74?=
 =?us-ascii?Q?k+ugUEeImksBsq6kCkP9d5ZWVqu3Q9KBZuuyKUjG+VSjP3aellm7lgHnFbd1?=
 =?us-ascii?Q?b1MJ83XT4C/gDA+N0DnQ7dQTyEtYqYrpGhvf4idIUCEyXJKIs5c2TVblnxx0?=
 =?us-ascii?Q?uK0/Yh1QeU6qCRgFArVByl1IFQ1eptkNhATgWly3w7p+dRExlkficw396JOZ?=
 =?us-ascii?Q?VUypOp1EbB8yZDwUWVa6eOwgYPffZirGdghtGdDrXNcEfhd/XUyD8YFnMcdH?=
 =?us-ascii?Q?T/o9NiE96z2WIANakVtkOurkg+BFrsI=3D?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c1e1dd71-3b57-4b42-356e-08df59932d4a
X-MS-Exchange-CrossTenant-AuthSource: AM0PR04MB5121.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 03:34:36.6110 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: RoiMrLOw3wyzrKmciHX2Cf4pLIB4L6LyR07/5xmZKPntoxE35dzTSxKGD+Q79j4NpqUaeW3p6jDwkXDdcEXsAVPbCn4Gsur7Bsmsh1wU7PI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CPJPR04MB504416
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

From: Ye Li <ye.li@nxp.com>

Enable fsl_lpspi driver for lpspi7 and sspi command to send/receive data.

Signed-off-by: Ye Li <ye.li@nxp.com>
---
Changes in v2:
 - Enable the LPSPI for lpspi7 on iMX95 EVK

 configs/imx95_evk.config | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/configs/imx95_evk.config b/configs/imx95_evk.config
index 4b1da0e7435..a378c99cd21 100644
--- a/configs/imx95_evk.config
+++ b/configs/imx95_evk.config
@@ -69,6 +69,7 @@ CONFIG_CMD_MMC=y
 CONFIG_CMD_PCI=y
 CONFIG_CMD_POWEROFF=y
 CONFIG_CMD_REMOTEPROC=y
+CONFIG_CMD_SPI=y
 CONFIG_CMD_TEMPERATURE=y
 CONFIG_CMD_SNTP=y
 CONFIG_CMD_CACHE=y
@@ -149,6 +150,7 @@ CONFIG_DM_SERIAL=y
 CONFIG_FSL_LPUART=y
 CONFIG_SPI=y
 CONFIG_DM_SPI=y
+CONFIG_FSL_LPSPI=y
 CONFIG_NXP_FSPI=y
 CONFIG_DM_THERMAL=y
 CONFIG_SCMI_THERMAL=y
-- 
2.50.1

