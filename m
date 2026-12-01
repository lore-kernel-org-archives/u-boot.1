Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D998A606A333
	for <u-boot@archiver.kernel.org>; Tue,  1 Dec 2026 09:28:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=OHMl0G2f;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=MIYJp0/T
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 94F786087F;
	Tue,  1 Dec 2026 09:28:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lwcL7RlPixON; Tue,  1 Dec 2026 09:28:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 0BFF960882
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796117322;
	b=rmAO7tPU/HGTP1LhQPdKgJQD5F1SZt6WXJhZ20TXsI8BQBONJvMLVzzbnux2pFM8ptW+
	 ZDBWDERaq+k348jXxw3B0Y8k2U4yYrnT3EjSDKSTjI9Z0ptdP0rPCbpNabQhkVGQmEolw
	 NfN6djowU7RN0ZlquCoJ3/eP4O9ElyIZQTD7HplTlUX6AB3aCZ/OUHQhLvxxNzZ3uprAF
	 /WT03cuktpMLmegSpRWIDAAenEtmTmfYDyiPYmEpfkuJoyxqRyA7/5m54nvO7YyVOxRIn
	 TJDWKjg9bK5FgYVCmGRrArG1+p69NnGnB7E/Sjm1qLXeVQ+Ld6c+5ItsYJ7LBOyHPTw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796117322;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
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
	bh=+Ge8/ON54+A7GRFHHizHZK9TbZOoVzM4qDgACCTTvlk=;
	b=g2d85U+s4AnybzEJ0kFyJfb8qrEI3nAm/yIAu3Ex/h/KopRQmGFvZXPB5BDqjLFyNCIG
	 UM4hMQedLB13LN4ubiNH33oJ2HSe+bIH07OiCRUP41vros/FxEiKyTPefyKjZNuJ1javc
	 QJD7QEJ1uG0CuzIjLE/MohH/p0fPtdf887IJBc+6nUhXJLX181LdPqxfMYcj5JC90WxxC
	 +FkSgPz/RiFp9Ymd3oIQ2exrUEsNNRJcfuwIkTLGiAWOkcGkM2FGkHCF+yMKivgTxcm8w
	 rFa+SyiErUnIWiVQIcH58kZyIBSKAdaKZqLna5Wnr48u7HX1O2m5NxFr0bHRox179ig==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796117322;
	bh=+Ge8/ON54+A7GRFHHizHZK9TbZOoVzM4qDgACCTTvlk=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=OHMl0G2fLWwhIXF1O1cvA+WvwICd0pmHn9PlA5bCiGJSrJBQXtBuAuzcu3QrABp2r
	 in/482YwZHHGO/UlB+AtJSsLejm1Q0aDHkX8uF6PVszmI51B7AoNZN0KpK+hs1Z/Je
	 LqOheQjBB82bVGQzJZm8Wg1QHqxDUJ8er516/pTLuZAj93RkjAUKunjjR+ZbMztHpS
	 yWcqLRanQNhAYAIXA3P6GBcDuz1csVWHqPLfKomolmQvnkPT/TFcA9bymZUx/+Cjkm
	 9nb3aynoo0B57LxvqQsSNSDxGA56tnDtFc2XgVjEkVjNUJTTlNOuMzFRX51449PfI1
	 UwjVRsXehJa4A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0BFF960882;
	Tue,  1 Dec 2026 09:28:42 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 11C0FA0F
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 09:28:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id EBD5540087
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 09:28:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eKGH5Y95wgW5 for <u-boot@lists.u-boot-project.org>;
 Tue,  1 Dec 2026 09:28:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org E3A5940024
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c20f::7"
Received-SPF: Permerror (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c20f::7;
 helo=osppr02cu001.outbound.protection.outlook.com;
 envelope-from=ye.li@oss.nxp.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com
 header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=MIYJp0/T
Received: from OSPPR02CU001.outbound.protection.outlook.com
 (mail-norwayeastazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c20f::7])
 by smtp2.osuosl.org (Postfix) with ESMTPS id E3A5940024
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 09:28:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com; 
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+Ge8/ON54+A7GRFHHizHZK9TbZOoVzM4qDgACCTTvlk=;
 b=MIYJp0/Tm3NGJAkyUvKdM2t5zMjrXo2AZY0gvowl3+S0E1G0kZA8bRqLfnE73fTxVkaxA1KeNZgu3HB2Fl9Qy8CfbWFB2/tsbk5wzycNSe3ROUtw22KcwKyASnRqoHMzqMqRyCLZwKWiituwjwaJMFpDZ4YafHxUcydBmUDa0hHYaxOYH89BVktArC8AyRZ9U1uyYPLJ2nv4V14DSJSfwRyNVttuZxYVeY/thRNLQOiIQ2qD/yFeqP82sjeK8N+ct7brvQLd8mIrvGI+sV1B3hucMWwQBy7FEEscHH048r9WBf7aJxV5X/38symuQ3rfsg/oTCTOPflb+ZvW75lSZA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AM0PR04MB5121.eurprd04.prod.outlook.com (2603:10a6:208:c1::16)
 by GVXPR04MB10327.eurprd04.prod.outlook.com (2603:10a6:150:1e2::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 09:28:31 +0000
Received: from AM0PR04MB5121.eurprd04.prod.outlook.com
 ([fe80::da59:a278:1b1a:4592]) by AM0PR04MB5121.eurprd04.prod.outlook.com
 ([fe80::da59:a278:1b1a:4592%5]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 09:28:31 +0000
From: ye.li@oss.nxp.com
To: festevam@gmail.com,
	u-boot@lists.u-boot-project.org,
	peng.fan@nxp.com
Cc: uboot-imx@nxp.com,
	alice.guo@nxp.com,
	ye.li@nxp.com
Subject: [PATCH 1/4] firmware: scmi: add sensor protocol support
Date: Tue,  1 Dec 2026 17:33:34 +0800
Message-Id: <20261201093337.2218928-1-ye.li@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2PR02CA0032.apcprd02.prod.outlook.com
 (2603:1096:4:195::12) To AM0PR04MB5121.eurprd04.prod.outlook.com
 (2603:10a6:208:c1::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM0PR04MB5121:EE_|GVXPR04MB10327:EE_
X-MS-Office365-Filtering-Correlation-Id: 7606700b-d265-427b-2f0a-08df4f8d7667
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|19092799006|1800799024|376014|366016|6133799003|18002099003|3023799007|261021135927099003|56012099006|5023799004|261022113327099003|11063799006|261022105027099003|261026135527099003|261022115727099003|261022075727099003|261026130827099003|261026121527099003|261026140227099003|261028144727099003|261021133027099003|261102123227099003|261009223027099003|261021130227099003|261021123027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: eplyE+bULvD2MpGq1h5o+JrMOvME9z5oGaebcdY1Bgizog1oHiFbWdukWdjLzhO82Thih//w8imNuIV2ABzq8DGAzTf3GLeh5CKv8cilB1QcNh449hOwHBiuAru08tfEgMzdn6FlKQhYhFITim8eVGMEbgzs82+MRkTtiOgLIV/lnJI5B8YeKMVxSFMWIe/OOcbZcqyEDqXur13NFAEKYS23RSPLTz+QpaV86gKeKMHowbZvOmw8Oayd9cpqeHHAPAybt4qENGDuXjITPlfXWqaEo4+6ScEFqkEA6f5dukk0aZwwnBDKBo8GiTKUSk6pX6C/vVUZStV/9svmPjDWRq709apPnrJUHErTFPL/g7CeCDmzx/pdg4y2FldYnpHMsutO5tIJH9WnwuOtifSTKH+BMkGL/894K5m8yzY8GUxghSfVyjEcxxJBc0XbO6VoSEHU9u2gOgs8zTw/YrP/ENhYm6m6E8TD1nGwJ4b2P2xFMlBDIniCKH6+vYb7YdU+Bxr5r3o75SCUbeGfBVTfgGPXU9yz1aduaBbxO1w41loyLWzbFsE2lOWI/teq6FlmFHUGRo/9fQngFv+TQ2eCSMDtBBP3lzcfbhLeS6+ZVFUL/6qkPqT75StVkTdpzBXB/bu2P4T1LW3ulylvBfBkVbGJZ8pDvuqHqTZulx0a+eo=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:AM0PR04MB5121.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(19092799006)(1800799024)(376014)(366016)(6133799003)(18002099003)(3023799007)(261021135927099003)(56012099006)(5023799004)(261022113327099003)(11063799006)(261022105027099003)(261026135527099003)(261022115727099003)(261022075727099003)(261026130827099003)(261026121527099003)(261026140227099003)(261028144727099003)(261021133027099003)(261102123227099003)(261009223027099003)(261021130227099003)(261021123027099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?sC3oM563Cy1rhMJnQ8SgEDeAwlf+fu+tlm8R3m1ixHAsmwmKoaWlW/0CnRi3?=
 =?us-ascii?Q?OFbhdFfklBokleyFUEbRF3USx0Di3tcI+5dxXfZoLWzrCunzbNOW74K7e9ZZ?=
 =?us-ascii?Q?Wad+CeAgCkqoBsYN2UZ+f7G7NdhkGUDV62roGb0v18m0NJ1T3X7VUIDU6lAP?=
 =?us-ascii?Q?byhwCXKnqU3KDMBNanTZuvLTutSzpxGxWSxVqkCHffiupbzBHIelD8x10CKK?=
 =?us-ascii?Q?K2Pkfog1Htsj3fUHqf2qJdmrJ2gs1W07k4ziIF/MerL73QkgrwhSrTiZP/Ph?=
 =?us-ascii?Q?o71TR9hcZdNqbSE7ZHXA+XB6XqfExD1jWighVJwCuMuz60yuiwtmxr4ViD8+?=
 =?us-ascii?Q?WWW3v87CfSOD8iRhCYUzwI/iAKIMERYXaPQy10KpcUqlllPN/lA2Gfh9TIGh?=
 =?us-ascii?Q?m/dTHIzJLJURFqAtFVvc7CpbPTRKUokBOR886kJzS6ngFOqWLwS+14lpYy15?=
 =?us-ascii?Q?iutbjuvUktV9QnhSSF26OpFmd472cZMmu/xd1J/50cE4vUHJ+KxAED2AWNko?=
 =?us-ascii?Q?bpLS5HZspzX+OdJPWqRFd2Kc+rw/ExBuGpCENgTB6qUo0lp8AarPn7uocr62?=
 =?us-ascii?Q?Eqma3mwFMFrz8olh7+eVaLx48wUnyRZDhEvLtdYa1rqam2x0VtrjBG1YtkDh?=
 =?us-ascii?Q?CmfHYNyEGbo024KW5ri/HDwT+YmAZy9/V0mXnhzjgarR1btNSuahUS61ay7E?=
 =?us-ascii?Q?wqprhVyD7Vx6WOnL8NzDCDIUcIhH4EygKsp+jvkqDAuLGbzDKXtmOgxQNBh0?=
 =?us-ascii?Q?HBuZm21DY0dWp3uX3+tl62C8eh2AjpPznkkJd2LwYxGZk8+W4r3qTx3htf9U?=
 =?us-ascii?Q?k5jyN/AmObiKzE5iQWcR81qJwczJPNKk/YwF0yyBYUqfwzpdqEv15dXRuPyI?=
 =?us-ascii?Q?6mdgSvBO7HHzo/lEJHiUU328aWiG7OecMGvMXB6N5uinKBvfhhyT4TrUnd25?=
 =?us-ascii?Q?fABRREfWoq8nyrgTK9f7xGos+a8fQCc0dS/iyxSe7AKAqs53lfVcm3TvWGIC?=
 =?us-ascii?Q?Lc1al6EkE251Wmn9t/4PmWstujYjxPOdBmtDeOkL+aA8Vbh/O2LnB8C7OX/b?=
 =?us-ascii?Q?o/inIW2VqmYjrT2nA3ISHAbVNqexmsUSBp+wP+vbww857303NYJS8XcbltnK?=
 =?us-ascii?Q?cukjziSabdFKAbAX5kDkwbFHrnWAHgeUH+O+yxotT/3yJJ3soRorhubrPR9n?=
 =?us-ascii?Q?AsO66O3Ryqx4epJh6nEFDs+thdPlbAQ/YjHF941pw0JHhXGO48//1PSu5x7D?=
 =?us-ascii?Q?CxihoXSdU1Kd9FodorHwF3W96HADxJ7HHCcyKols5yNscdt3y3CcYC8gWAK3?=
 =?us-ascii?Q?fMjUZa/T732LQujERCzutODBq7EGYIlMYW+7ucuAzFVnoJ17tmhSWcFvmnx2?=
 =?us-ascii?Q?fr8cCBIBoMCOSiRdsHtACSmCt6MiDBzjBWrldADlIhyqhUf5C2DPtrEZlhII?=
 =?us-ascii?Q?8c7q9ba56LVcGGJRzjF52Kj3tOKvGa1OI9BFAsm2FIFJTV82Wo8YDrKOyXXu?=
 =?us-ascii?Q?q798DqFyJfMQqUz6JCr96yXlKan87VdxrWb/Nml+chfN2fCPiKC/CN32J5mt?=
 =?us-ascii?Q?12iM1F0R/nPPTVzHolJk+/g0q4QkCEoh6qPIPB/RVfD3FeJaSkTljaDol6N6?=
 =?us-ascii?Q?t1yZ7sbZ37vsnl+qVGFRC0h5b5BdGnFaFUT8ToVtD6seQssiDDxe9qkSy0CK?=
 =?us-ascii?Q?aJ4RXBwmnZbY0w7efsJDGW0RyFmTbTROcoUCchECKn3vr4JMuImtVbNxEU7P?=
 =?us-ascii?Q?BEKrGCyJpjEebJ00q9QWGtjheGlvsG8=3D?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7606700b-d265-427b-2f0a-08df4f8d7667
X-MS-Exchange-CrossTenant-AuthSource: AM0PR04MB5121.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 09:28:31.0835 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: c/JBixmugZyeTqaR3TtluKrg3gvo9udrQaYALbSHTPQ2hcGuRz3lOPxs0+3Qj640hNDoIzmUr8eBaafFOXoGFAiT6SOTN5maAgg4PqKiEyc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR04MB10327
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FORGED_SPF_HELO,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	T_SPF_PERMERROR,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ye Li <ye.li@nxp.com>

Add an SCMI sensor protocol driver with APIs for sensor discovery,
metadata, scalar readings and configuration. Support Sensor protocol
versions 1.0, 2 and 3, including paginated descriptor responses.

Register the protocol with the SCMI agent so consumers can access
sensors independently of the thermal framework.

Assisted-by: Github-Copilot:gpt-6.1-sol
Signed-off-by: Ye Li <ye.li@nxp.com>
---
 drivers/firmware/scmi/Kconfig             |  11 +
 drivers/firmware/scmi/Makefile            |   1 +
 drivers/firmware/scmi/scmi_agent-uclass.c |  10 +
 drivers/firmware/scmi/sensor.c            | 335 ++++++++++++++++++++++
 include/scmi_agent-uclass.h               |   5 +
 include/scmi_protocols.h                  |  69 +++++
 include/scmi_sensor.h                     |  65 +++++
 7 files changed, 496 insertions(+)
 create mode 100644 drivers/firmware/scmi/sensor.c
 create mode 100644 include/scmi_sensor.h

diff --git a/drivers/firmware/scmi/Kconfig b/drivers/firmware/scmi/Kconfig
index 64bc9aef5af..85b73d462d9 100644
--- a/drivers/firmware/scmi/Kconfig
+++ b/drivers/firmware/scmi/Kconfig
@@ -43,6 +43,17 @@ config SCMI_AGENT_OPTEE
 	  Enable the SCMI communication channel based on OP-TEE transport
 	  for compatible "linaro,scmi-optee".
 
+config SCMI_SENSOR
+	bool "Enable SCMI sensor protocol"
+	depends on SCMI_FIRMWARE
+	help
+	  Provide generic discovery, signed scalar readings and configuration
+	  for SCMI sensors, independently of the thermal adapter. Axis metadata
+	  is retained, but axis descriptions and readings are not implemented.
+	  Firmware must paginate descriptor responses within a 100-byte
+	  payload, compatible with a 128-byte SMT channel. This is a platform
+	  payload limit, not a limit on the total number of sensors.
+
 config SCMI_ID_VENDOR_80
 	bool
 
diff --git a/drivers/firmware/scmi/Makefile b/drivers/firmware/scmi/Makefile
index 761d89a1161..75ee44520d4 100644
--- a/drivers/firmware/scmi/Makefile
+++ b/drivers/firmware/scmi/Makefile
@@ -1,5 +1,6 @@
 obj-y	+= scmi_agent-uclass.o
 obj-y	+= base.o
+obj-$(CONFIG_SCMI_SENSOR)		+= sensor.o
 obj-y	+= smt.o
 obj-$(CONFIG_SCMI_AGENT_SMCCC)		+= smccc_agent.o
 obj-$(CONFIG_SCMI_AGENT_MAILBOX)	+= mailbox_agent.o
diff --git a/drivers/firmware/scmi/scmi_agent-uclass.c b/drivers/firmware/scmi/scmi_agent-uclass.c
index 9159e59385b..42d1359db46 100644
--- a/drivers/firmware/scmi/scmi_agent-uclass.c
+++ b/drivers/firmware/scmi/scmi_agent-uclass.c
@@ -111,6 +111,11 @@ struct udevice *scmi_get_protocol(struct udevice *dev,
 		proto = priv->pinctrl_dev;
 		break;
 #endif
+#if IS_ENABLED(CONFIG_SCMI_SENSOR)
+	case SCMI_PROTOCOL_ID_SENSOR:
+		proto = priv->sensor_dev;
+		break;
+#endif
 #if IS_ENABLED(CONFIG_SCMI_ID_VENDOR_80)
 	case SCMI_PROTOCOL_ID_VENDOR_80:
 		proto = priv->vendor_dev_80;
@@ -189,6 +194,11 @@ static int scmi_add_protocol(struct udevice *dev,
 		priv->pinctrl_dev = proto;
 		break;
 #endif
+#if IS_ENABLED(CONFIG_SCMI_SENSOR)
+	case SCMI_PROTOCOL_ID_SENSOR:
+		priv->sensor_dev = proto;
+		break;
+#endif
 #if IS_ENABLED(CONFIG_SCMI_ID_VENDOR_80)
 	case SCMI_PROTOCOL_ID_VENDOR_80:
 		priv->vendor_dev_80 = proto;
diff --git a/drivers/firmware/scmi/sensor.c b/drivers/firmware/scmi/sensor.c
new file mode 100644
index 00000000000..4d22287d15e
--- /dev/null
+++ b/drivers/firmware/scmi/sensor.c
@@ -0,0 +1,335 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Copyright 2026 NXP
+ */
+
+#include <dm.h>
+#include <scmi_agent.h>
+#include <scmi_agent-uclass.h>
+#include <scmi_sensor.h>
+#include <asm/unaligned.h>
+#include <linux/errno.h>
+
+/*
+ * Use one response page, not a buffer for the complete sensor list. A
+ * 100-byte payload fits a 128-byte SMT channel including its 28-byte header.
+ * Firmware must paginate within this payload limit; it is not a limit on
+ * the total number of sensors or a requested descriptor count.
+ */
+#define SCMI_SENSOR_PAGE_SIZE	100
+#define SCMI_SENSOR_DESC_SIZE	28
+
+struct scmi_sensor_priv {
+	u32 version;
+};
+
+/* Decode status even for a status-only error response. Never inspect fields
+ * outside the actual payload, even when the transport buffer is larger.
+ */
+static int sensor_xfer(struct udevice *dev, u32 command, const void *in,
+		       size_t in_size, void *out, size_t capacity,
+		       size_t minimum, size_t *actual)
+{
+	struct scmi_msg msg = {
+		.protocol_id = SCMI_PROTOCOL_ID_SENSOR,
+		.message_id = command,
+		.in_msg = (u8 *)in,
+		.in_msg_sz = in_size,
+		.out_msg = out,
+		.out_msg_sz = capacity,
+	};
+	int ret;
+
+	ret = devm_scmi_process_msg(dev, &msg);
+	if (ret)
+		return ret;
+	if (msg.out_msg_sz < sizeof(u32) || msg.out_msg_sz > capacity)
+		return -EPROTO;
+	ret = scmi_to_linux_errno((s32)get_unaligned_le32(out));
+	if (ret)
+		return ret;
+	if (msg.out_msg_sz < minimum)
+		return -EPROTO;
+	if (actual)
+		*actual = msg.out_msg_sz;
+
+	return 0;
+}
+
+static bool sensor_is_legacy(struct udevice *dev)
+{
+	struct scmi_sensor_priv *priv = dev_get_priv(dev);
+
+	return priv->version == 0x10000;
+}
+
+int scmi_sensor_get_count(struct udevice *dev, u16 *count)
+{
+	u8 out[sizeof(struct scmi_sensor_protocol_attrs_out)] = { 0 };
+	int ret;
+
+	if (!count)
+		return -EINVAL;
+	ret = sensor_xfer(dev, SCMI_PROTOCOL_ATTRIBUTES, NULL, 0, out,
+			  sizeof(out), sizeof(out), NULL);
+	if (!ret)
+		*count = get_unaligned_le16(out + 4);
+
+	return ret;
+}
+
+static int sensor_decode(struct udevice *dev, const u8 *buf, size_t size,
+			 struct scmi_sensor_info *info, size_t *used)
+{
+	struct scmi_sensor_info desc = { 0 };
+	size_t length = SCMI_SENSOR_DESC_SIZE;
+	int exponent;
+
+	if (size < length)
+		return -EPROTO;
+	desc.id = get_unaligned_le32(buf);
+	desc.attr_low = get_unaligned_le32(buf + 4);
+	desc.attr_high = get_unaligned_le32(buf + 8);
+	memcpy(desc.name, buf + 12, SCMI_SENSOR_NAME_LEN);
+	desc.type = desc.attr_high & 0xff;
+	exponent = (desc.attr_high >> 11) & 0x1f;
+	desc.exponent = exponent >= 16 ? exponent - 32 : exponent;
+	if (!sensor_is_legacy(dev)) {
+		desc.has_axes = !!(desc.attr_high & SCMI_SENSOR_HAS_AXES);
+		if (desc.has_axes) {
+			desc.num_axes = (desc.attr_high >> 16) & 0x3f;
+			if (!desc.num_axes)
+				return -EPROTO;
+		}
+		desc.extended = !!(desc.attr_low & SCMI_SENSOR_EXT_ATTRS);
+		if (desc.extended) {
+			length += 4;
+			if (!desc.has_axes)
+				length += 20;
+			if (size < length)
+				return -EPROTO;
+			desc.power = get_unaligned_le32(buf + 28);
+			if (!desc.has_axes) {
+				desc.resolution = get_unaligned_le32(buf + 32);
+				desc.min_range = (s64)get_unaligned_le64(buf + 36);
+				desc.max_range = (s64)get_unaligned_le64(buf + 44);
+			}
+		}
+	}
+	*info = desc;
+	*used = length;
+
+	return 0;
+}
+
+/* Validate the whole page before returning metadata to consumers. */
+static int sensor_page(struct udevice *dev, u32 index, u16 total, u8 *buf,
+		       size_t capacity, u16 *returned, u16 *left,
+		       size_t *length)
+{
+	struct scmi_sensor_description_in in;
+	struct scmi_sensor_info info;
+	u32 flags, count, remaining;
+	size_t offset = 8, used, size;
+	int ret;
+	u32 i;
+
+	put_unaligned_le32(index, &in.index);
+	memset(buf, 0, capacity);
+	ret = sensor_xfer(dev, SCMI_SENSOR_DESCRIPTION_GET, &in, sizeof(in),
+			  buf, capacity, 8, &size);
+	if (ret)
+		return ret;
+	flags = get_unaligned_le32(buf + 4);
+	count = flags & 0xfff;
+	remaining = flags >> 16;
+	if (!count || index >= total || count > total - index ||
+	    remaining != total - index - count)
+		return -EPROTO;
+	for (i = 0; i < count; i++) {
+		ret = sensor_decode(dev, buf + offset, size - offset, &info,
+				    &used);
+		if (ret)
+			return ret;
+		offset += used;
+	}
+	if (offset != size)
+		return -EPROTO;
+	*returned = count;
+	*left = remaining;
+	*length = size;
+
+	return 0;
+}
+
+int scmi_sensor_get_info(struct udevice *dev, u32 index,
+			 struct scmi_sensor_info *info)
+{
+	struct scmi_sensor_info desc;
+	u8 buf[SCMI_SENSOR_PAGE_SIZE];
+	u16 total, returned, remaining;
+	size_t size, used;
+	int ret;
+
+	if (!info)
+		return -EINVAL;
+	ret = scmi_sensor_get_count(dev, &total);
+	if (ret)
+		return ret;
+	if (index >= total)
+		return -ERANGE;
+	ret = sensor_page(dev, index, total, buf, sizeof(buf), &returned,
+			  &remaining, &size);
+	if (!ret)
+		ret = sensor_decode(dev, buf + 8, size - 8, &desc, &used);
+	if (!ret)
+		*info = desc;
+
+	return ret;
+}
+
+int scmi_sensor_discover(struct udevice *dev,
+			 int (*visit)(const struct scmi_sensor_info *info, void *ctx),
+			 void *ctx)
+{
+	struct scmi_sensor_info info;
+	u8 buf[SCMI_SENSOR_PAGE_SIZE];
+	u16 total, returned, remaining;
+	u32 index = 0;
+	size_t size, offset, used;
+	int ret, i;
+
+	if (!visit)
+		return -EINVAL;
+	ret = scmi_sensor_get_count(dev, &total);
+	if (ret || !total)
+		return ret;
+	do {
+		ret = sensor_page(dev, index, total, buf, sizeof(buf), &returned,
+				  &remaining, &size);
+		if (ret)
+			return ret;
+		offset = 8;
+		for (i = 0; i < returned; i++) {
+			ret = sensor_decode(dev, buf + offset, size - offset,
+					    &info, &used);
+			if (ret)
+				return ret;
+			offset += used;
+			ret = visit(&info, ctx);
+			if (ret)
+				return ret > 0 ? 0 : ret;
+		}
+		index += returned;
+	} while (remaining);
+
+	return 0;
+}
+
+int scmi_sensor_read(struct udevice *dev, const struct scmi_sensor_info *info,
+		     s64 *value)
+{
+	struct scmi_sensor_reading_in in = { 0 };
+	u8 out[sizeof(struct scmi_sensor_reading_out)] = { 0 };
+	size_t size = sensor_is_legacy(dev) ? 12 : sizeof(out);
+	int ret;
+
+	if (!info || !value)
+		return -EINVAL;
+	if (info->has_axes)
+		return -EOPNOTSUPP;
+	put_unaligned_le32(info->id, &in.id);
+	ret = sensor_xfer(dev, SCMI_SENSOR_READING_GET, &in, sizeof(in),
+			  out, size, size, NULL);
+	if (!ret)
+		*value = (s64)get_unaligned_le64(out + 4);
+
+	return ret;
+}
+
+int scmi_sensor_config_get(struct udevice *dev, u32 id, u32 *config)
+{
+	u32 in;
+	u8 out[sizeof(struct scmi_sensor_config_out)] = { 0 };
+	int ret;
+
+	if (!config)
+		return -EINVAL;
+	if (sensor_is_legacy(dev))
+		return -EOPNOTSUPP;
+	put_unaligned_le32(id, &in);
+	ret = sensor_xfer(dev, SCMI_SENSOR_CONFIG_GET, &in, sizeof(in),
+			  out, sizeof(out), sizeof(out), NULL);
+	if (!ret)
+		*config = get_unaligned_le32(out + 4);
+
+	return ret;
+}
+
+int scmi_sensor_config_set(struct udevice *dev, u32 id, u32 config)
+{
+	struct scmi_sensor_config_in in;
+	u32 out = 0;
+
+	if (sensor_is_legacy(dev))
+		return -EOPNOTSUPP;
+	put_unaligned_le32(id, &in.id);
+	put_unaligned_le32(config, &in.config);
+	return sensor_xfer(dev, SCMI_SENSOR_CONFIG_SET, &in, sizeof(in),
+			   &out, sizeof(out), sizeof(out), NULL);
+}
+
+int scmi_sensor_enable(struct udevice *dev, u32 id)
+{
+	u32 config;
+	int ret;
+
+	if (sensor_is_legacy(dev))
+		return 0;
+	ret = scmi_sensor_config_get(dev, id, &config);
+	if (ret)
+		return ret;
+	if (config & SCMI_SENSOR_CFG_ENABLE)
+		return 0;
+	config = (config & SCMI_SENSOR_CFG_TIMESTAMP) | SCMI_SENSOR_CFG_ENABLE;
+
+	return scmi_sensor_config_set(dev, id, config);
+}
+
+static int scmi_sensor_probe(struct udevice *dev)
+{
+	struct scmi_sensor_priv *priv = dev_get_priv(dev);
+	u8 out[sizeof(struct scmi_protocol_version_out)] = { 0 };
+	u32 version;
+	int ret;
+
+	ret = devm_scmi_of_get_channel(dev);
+	if (ret)
+		return ret;
+	ret = sensor_xfer(dev, SCMI_PROTOCOL_VERSION, NULL, 0, out,
+			  sizeof(out), sizeof(out), NULL);
+	if (ret)
+		return ret;
+	version = get_unaligned_le32(out + 4);
+	if (version != 0x10000 && (version >> 16) != 2 &&
+	    (version >> 16) != 3)
+		return -EPROTONOSUPPORT;
+	priv->version = version;
+
+	return 0;
+}
+
+U_BOOT_DRIVER(scmi_sensor) = {
+	.name = "scmi_sensor",
+	.id = UCLASS_NOP,
+	.probe = scmi_sensor_probe,
+	.flags = DM_FLAG_PRE_RELOC,
+	.priv_auto = sizeof(struct scmi_sensor_priv),
+};
+
+static const struct scmi_proto_match scmi_sensor_match[] = {
+	{ .proto_id = SCMI_PROTOCOL_ID_SENSOR },
+	{ }
+};
+
+U_BOOT_SCMI_PROTO_DRIVER(scmi_sensor, scmi_sensor_match);
diff --git a/include/scmi_agent-uclass.h b/include/scmi_agent-uclass.h
index c9d77ad8ec7..2d34851f2de 100644
--- a/include/scmi_agent-uclass.h
+++ b/include/scmi_agent-uclass.h
@@ -1,6 +1,7 @@
 /* SPDX-License-Identifier: GPL-2.0+ */
 /*
  * Copyright (C) 2019-2020 Linaro Limited.
+ * Copyright 2026 NXP
  */
 #ifndef _SCMI_AGENT_UCLASS_H
 #define _SCMI_AGENT_UCLASS_H
@@ -28,6 +29,7 @@ struct scmi_channel;
  * @resetdom_dev:	SCMI reset domain protocol device
  * @voltagedom_dev:	SCMI voltage domain protocol device
  * @pinctrl_dev:	SCMI pin control protocol device
+ * @sensor_dev:		SCMI sensor protocol device
  */
 struct scmi_agent_priv {
 	u32 version;
@@ -55,6 +57,9 @@ struct scmi_agent_priv {
 #if IS_ENABLED(CONFIG_PINCTRL_SCMI) || IS_ENABLED(CONFIG_PINCTRL_IMX_SCMI)
 	struct udevice *pinctrl_dev;
 #endif
+#if IS_ENABLED(CONFIG_SCMI_SENSOR)
+	struct udevice *sensor_dev;
+#endif
 #if IS_ENABLED(CONFIG_SCMI_ID_VENDOR_80)
 	struct udevice *vendor_dev_80;
 #endif
diff --git a/include/scmi_protocols.h b/include/scmi_protocols.h
index 86165f8ba5e..ca6683d2f1d 100644
--- a/include/scmi_protocols.h
+++ b/include/scmi_protocols.h
@@ -2,6 +2,7 @@
 /*
  * Copyright (c) 2015-2019, Arm Limited and Contributors. All rights reserved.
  * Copyright (C) 2019-2020, Linaro Limited
+ * Copyright 2026 NXP
  */
 #ifndef _SCMI_PROTOCOLS_H
 #define _SCMI_PROTOCOLS_H
@@ -1504,4 +1505,72 @@ int scmi_pinctrl_settings_configure_one(struct udevice *dev, enum select_type se
 int scmi_pinctrl_set_function(struct udevice *dev, enum select_type select_type,
 			      unsigned int selector, u32 function_id);
 
+/* SCMI Sensor Management Protocol (versions 1.0, 2.x and 3.x). */
+enum scmi_sensor_message_id {
+	SCMI_SENSOR_DESCRIPTION_GET = 0x3,
+	SCMI_SENSOR_READING_GET = 0x6,
+	SCMI_SENSOR_AXIS_DESCRIPTION_GET = 0x7,
+	SCMI_SENSOR_CONFIG_GET = 0x9,
+	SCMI_SENSOR_CONFIG_SET = 0xa,
+};
+
+#define SCMI_SENSOR_NAME_LEN		16
+#define SCMI_SENSOR_TYPE_CELSIUS		2
+#define SCMI_SENSOR_EXT_ATTRS		BIT(8)
+#define SCMI_SENSOR_HAS_AXES		BIT(8)
+#define SCMI_SENSOR_CFG_ENABLE		BIT(0)
+#define SCMI_SENSOR_CFG_TIMESTAMP	BIT(1)
+
+struct scmi_sensor_protocol_attrs_out {
+	s32 status;
+	u16 num_sensors;
+	u8 max_requests;
+	u8 reserved;
+	u32 reg_addr_low;
+	u32 reg_addr_high;
+	u32 reg_size;
+};
+
+/* Only the fixed prefix: optional fields must be decoded by version/flags. */
+struct scmi_sensor_desc {
+	u32 id;
+	u32 attr_low;
+	u32 attr_high;
+	char name[SCMI_SENSOR_NAME_LEN];
+};
+
+struct scmi_sensor_description_in {
+	u32 index;
+};
+
+struct scmi_sensor_description_out {
+	s32 status;
+	u32 flags; /* returned count [11:0], remaining count [31:16] */
+	u8 descriptors[];
+};
+
+struct scmi_sensor_reading_in {
+	u32 id;
+	u32 flags;
+};
+
+/* v1.0 ends after value_high; modern scalar replies also have a timestamp. */
+struct scmi_sensor_reading_out {
+	s32 status;
+	u32 value_low;
+	u32 value_high;
+	u32 timestamp_low;
+	u32 timestamp_high;
+};
+
+struct scmi_sensor_config_in {
+	u32 id;
+	u32 config;
+};
+
+struct scmi_sensor_config_out {
+	s32 status;
+	u32 config;
+};
+
 #endif /* _SCMI_PROTOCOLS_H */
diff --git a/include/scmi_sensor.h b/include/scmi_sensor.h
new file mode 100644
index 00000000000..dd93c624a18
--- /dev/null
+++ b/include/scmi_sensor.h
@@ -0,0 +1,65 @@
+/* SPDX-License-Identifier: GPL-2.0+ */
+/*
+ * Copyright 2026 NXP
+ */
+#ifndef _SCMI_SENSOR_H
+#define _SCMI_SENSOR_H
+
+#include <linux/types.h>
+#include <scmi_protocols.h>
+
+struct udevice;
+
+/* Host-endian metadata. Axis metadata is retained, but axis reads are not
+ * implemented. Extended scalar fields are valid only when extended is true
+ * and has_axes is false. Names are always NUL terminated.
+ */
+struct scmi_sensor_info {
+	u32 id;
+	u32 attr_low;
+	u32 attr_high;
+	char name[SCMI_SENSOR_NAME_LEN + 1];
+	u8 type;
+	s8 exponent;
+	bool has_axes;
+	u8 num_axes;
+	bool extended;
+	u32 power;
+	u32 resolution;
+	s64 min_range;
+	s64 max_range;
+};
+
+/* All interfaces take a probed sensor protocol device, not a thermal child.
+ * Return zero or negative errno; output arguments remain untouched on error.
+ */
+int scmi_sensor_get_count(struct udevice *dev, u16 *count);
+int scmi_sensor_get_info(struct udevice *dev, u32 index,
+			 struct scmi_sensor_info *info);
+
+/* Walk descriptor pages by index, not sensor ID. Callback metadata is valid
+ * only during the call. Callback: 0 continues, positive stops successfully,
+ * negative aborts with that errno. Pages are completely validated before any
+ * callback. Reuses a 100-byte stack page until the returned remaining count
+ * is zero; firmware must paginate within this payload limit. Larger pages
+ * fail rather than being truncated. No sensor-count-proportional allocation.
+ */
+int scmi_sensor_discover(struct udevice *dev,
+			 int (*visit)(const struct scmi_sensor_info *info, void *ctx),
+			 void *ctx);
+
+/* Synchronous signed scalar reading. Axis-bearing descriptors return
+ * -EOPNOTSUPP; timestamps and axis-description/read commands are not exposed.
+ */
+int scmi_sensor_read(struct udevice *dev, const struct scmi_sensor_info *info,
+		     s64 *value);
+int scmi_sensor_config_get(struct udevice *dev, u32 id, u32 *config);
+int scmi_sensor_config_set(struct udevice *dev, u32 id, u32 config);
+
+/* v1.0 needs no configuration and succeeds without messages. Modern versions
+ * propagate get/set errors. Preserve only timestamp enable, enable the sensor,
+ * and leave the update interval unchanged (interval field zero).
+ */
+int scmi_sensor_enable(struct udevice *dev, u32 id);
+
+#endif /* _SCMI_SENSOR_H */
-- 
2.50.1

