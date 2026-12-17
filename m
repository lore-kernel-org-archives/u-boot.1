Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 785A3606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 11:52:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=mvOCT0En
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2281B60EE5;
	Thu, 17 Dec 2026 11:52:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QXZ-D6F0ZJbp; Thu, 17 Dec 2026 11:52:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7495D60EF7
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797508354;
	b=a6GvVyjh+uSxPQFLChjZcxt7gF8dVBqhQ1HovJTgLQFDiOxa38dFAaBj00OX5xlKFYZJ
	 /dT0FJBlo0L95/ukqtxGXhAc84ZXNwRf6cIbO10pCjZQ9/vuGAD8NBifkWg3WbQlouEqC
	 Y8ekSBG0NVUBCLrZTZkDrCxoLFA/QFWsVETu4DffheLuK5LIWvxnF9k06jEP78ZyEZUSr
	 u63gkc14k8duhM7oeWtzwcLhKj3yWDK6YozWLXFqH144KffTSQ0E1iWi1JpUH/S36pyIw
	 FAQ/Te7fdxDneAiqPlrruA6X6ZGkCzQc6baF3aN3Ix2/McFl3dZJUFfP43PsLWBfqww==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797508354;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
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
	bh=bu44XICNVcos4FXAh4a0IAPRo8ssKxnE8Gj9h1ECQT0=;
	b=c6nqzv+5e7s9bzRfHKS8D5iBqzBNRg0eoUuKAQIr1flOatWFV9LVIN0qG1fhzvcImGqb
	 r7WB6KcB3OpU46blcU3OsRc6rndYjENL59N38raO0pcUWJAhOqRUgaVHbBWbDGBO8O6WM
	 gibwdIuupNvynbVHZ9+7FvYtVh5m1Abw4cKVsFQiSoGNZGKNt/jhavnGHp7HfgtyGXKCK
	 3ylTCYor1gh/CVlWeoms8q6Ezvwi/jXSPxHsnFubV06I5G16XcD8imRnSdbBJrpbVe6Vi
	 BH993mfGhLwKPkLDnE+knsMzvRi/vsRDaKaO+gSdM/4edPMPpio4Wgnb8kXOkT7f+/g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797508354;
	bh=bu44XICNVcos4FXAh4a0IAPRo8ssKxnE8Gj9h1ECQT0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=mvOCT0Enjzd5t57PrjhoZGUCBpUXawWe3scEV5V/syuqgtnPlxnyzmsai1w3r4vz/
	 k7AbgA4aZMtRK+08KLViW+WnMJC9fjpoXPwLw/S28qC4GOEIJYuB4w88OoCDWX+9MZ
	 KrAwCBXZ3PCEjJoOiUvm3WnQP8w2/WcA5imsS+LpBz/C3zuphORPyTsfEYJFVOZOXc
	 ekEAWBpnK6td4EQI/dFW58oR9Ghr3AHHeRZmMMDwML89EDLifOWUDD/K7WzE9RAj6H
	 JTjSU07lPQoINA2GyLTyhVJSF/xk/Yk0Oi8o+MpSwzXmDE31wR3QEwhnNqGIEI6MQV
	 MKHch158WouvA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7495D60EF7;
	Thu, 17 Dec 2026 11:52:34 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 20D60105
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 11:52:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 1DFBE40712
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 11:52:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id M-Dsh0Wf-XNq for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 11:52:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 0BE6C40722
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2406:e500:4420:2::702"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2406:e500:4420:2::702;
 helo=chn02-sh0-obe.outbound.protection.partner.outlook.cn;
 envelope-from=joshua.yeong@starfivetech.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=starfivetech.com
Received: from CHN02-SH0-obe.outbound.protection.partner.outlook.cn
 (mail-sh0chn02on20702.outbound.protection.partner.outlook.cn
 [IPv6:2406:e500:4420:2::702])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 0BE6C40722
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 11:52:28 +0000 (UTC)
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18) by BJXPR01MB0581.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:13::20) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.18; Thu, 17 Dec
 2026 11:52:15 +0000
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 ([fe80::88f8:86eb:a080:3eca]) by
 BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn ([fe80::88f8:86eb:a080:3eca%5])
 with mapi id 15.21.0688.018; Thu, 17 Dec 2026 11:52:15 +0000
From: Joshua Yeong <joshua.yeong@starfivetech.com>
To: u-boot@lists.u-boot-project.org
Cc: trini@konsulko.com, jerome.forissier@arm.com, Frank.Sae@motor-comm.com,
 pro@denx.de, Joshua Yeong <joshua.yeong@starfivetech.com>
Subject: [PATCH v2 2/3] net: phy: motorcomm: Only program the RGMII delays in
 RGMII mode
Date: Thu, 17 Dec 2026 19:51:42 +0800
Message-ID: <20261217115145.398841-3-joshua.yeong@starfivetech.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217115145.398841-1-joshua.yeong@starfivetech.com>
References: <20261217115145.398841-1-joshua.yeong@starfivetech.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SHXPR01CA0015.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c311:1b::24) To BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BJXPR01MB0535:EE_|BJXPR01MB0581:EE_
X-MS-Office365-Filtering-Correlation-Id: bcb7e2e9-763a-4c81-574f-08df5c3431d3
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|52116014|376014|1800799024|23010399003|56012099006|18002099003|22082099003|261028144727099003|261026121527099003|261102123227099003|261021123027099003|261021121427099003|261009223027099003|38350700014|261022105027099003|10067099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: iE9lRd+csY5FJ1TTCZKMkCHyePCGbIQr2ITN0hCQlaHyOfBOM8h/+oXEUlz1kHgfo8Ed59O8vzh2kIsjSWlCgYZKTyazcYefgro1TG+t1fYgW+Z7a+o+wETjrHgeCexZ9AvJp2ZYMWlGyT3IXpmBxTarhDQjs/P1zfYcRHGt3JVxIXm7XmJ9BtZBBKms8jctvZRWiQ3CDip5sIIuwpH+GiUkQDW4PoZLHCxv8Shu4aqr8EuNKH8FyxWUAwyp9txpgyRUKraosOpLolX7q20cmbkpJkwKq/wTQFZ1jhlTGXWm3q0LxlB3BhsQui4WBHBWvFNjdaSRpnKQO0Hr6BNZ+pkckfM+FYGAhAVDbc1qFc4a84fZNvTSDF9BbZ++0uQgBpGoAu3+p8KI2Q8BGZ6f0bhXvvt6RsUbG8QRrjosFBfCts676gJQevy8yU2YVfkou1jkf3WqhjUySPCSu3PZREVn9Y/PHaWidA2CEW2uFDAGk71pTurh64rPlrXuEKAR25b7+6wiSG6ZEQ4ofdUuoHQBkh+bxA0GwP6aO/UKuSYQdMp4Jau9Pj+eWEShjewD
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn; PTR:;
 CAT:NONE;
 SFS:(13230040)(366016)(52116014)(376014)(1800799024)(23010399003)(56012099006)(18002099003)(22082099003)(261028144727099003)(261026121527099003)(261102123227099003)(261021123027099003)(261021121427099003)(261009223027099003)(38350700014)(261022105027099003)(10067099003)(261026140227099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?V23ML5S71WRrJ1BMo0pSE4JZQqg8n1Po0mXlLQntN/XEhBExIY3UAOQCWItW?=
 =?us-ascii?Q?LimcPkMuONakqnUwPMqMMYGxtQS2mU1p8+9oIR/Pxc0i3w4WU4kJi6jD24Yk?=
 =?us-ascii?Q?BjRl48QViWWY4/mOZMa2sf/i/rPoCj3Pu6T0RwGjLAPY56hFYWpoOzpnGkHd?=
 =?us-ascii?Q?61mLyasnsBN9UQIOcdl2rk1v9n/BM9CHjwKKbWmlY8lUq4H0ebghO2c3vXVJ?=
 =?us-ascii?Q?vkrpoJgWLGyuc7cIg3I+RFhYaG++9o71OzXbLQAyyvoRWLGwyEzgzvGIoznG?=
 =?us-ascii?Q?3GQ1H9nx9KK/mDiWEHBLbIZaghjX0WHNZ3HBiUD52nelj8CuC4Vn6sScCvDH?=
 =?us-ascii?Q?ndq77Oft6OSYjyqVbKU9Gj/j+ooOm3sI5pufGzbZEoKacrOYNgsq4DMJlimp?=
 =?us-ascii?Q?ZSFoUwz6Il4VPJ4arSXEXpfYdO5wRis9PHizYKVREGwQwgojN5snfxchW/2k?=
 =?us-ascii?Q?cN+4kRXHacUR4inbA2TufuaR1hWQSVFdiqOUR1GGO8n4sVB55zb56yTMJFbW?=
 =?us-ascii?Q?/u2+cnHIa0GCFtXCsS7XZlcBBbxGYyB3nwQpTzLEhuyxAN92k9nP4zwwcv5F?=
 =?us-ascii?Q?s24b/LtiokHIkpWwq3BkyxRr4Hn4JM6ZIrQLOuTLZQnmT+/ELKZaTfR4zjWa?=
 =?us-ascii?Q?jPvCir3U6RkJZ2Qrpvs75cBDnSWv7jovGL6Lfbddav8wGujEmXWOFfLUSeua?=
 =?us-ascii?Q?qkEJHnVZZXiVmxpg+XVIptLpAEZlWP7K0xaQjZaczfKOU0kPw0iIGr9YTwdT?=
 =?us-ascii?Q?WRyNk2ELVOhfnxv37+mrg5o778r6UwggjcvZkVRIzfMvTZJ1s0SWIOEPDVeq?=
 =?us-ascii?Q?bFYIxtwQ65wES+zPWR3HbSSSrdZU0K1m8UaCjwejwpsMh3JHNbuqEDQ0dD38?=
 =?us-ascii?Q?N+MEGIYR9zSlJ4+ncsd0sM1XqC1SMewApvP76z506xiQlac7xVnh6IqV+Enj?=
 =?us-ascii?Q?iOJq1qJbbBh+fBHBuvoyryvo0ZXsXX9RtjpkD1qe28TaSkf669/dk3Ab4i9D?=
 =?us-ascii?Q?rVg5+Dk5pa2wMzEXzdSmh0ZP2wZc31xRP/KgkAnktNqBrb8b3NObC2lB8JTC?=
 =?us-ascii?Q?hBErQjBHsYsiOOlQKs96QeekwBtTY8/wWW7Nlq+SRsLxmocynUAX0AmBLWnj?=
 =?us-ascii?Q?1OckM7Ng00BRGledTV9PYoxP+v4dCorGTeTabelxQXKZRse2Rnq7noXSiXUU?=
 =?us-ascii?Q?cWBYN3EyDOC45vTLpL7TqVdGkmzttRQfgRidN5AbuTK7U9A3P829qWmSJKQq?=
 =?us-ascii?Q?7bufq2c3SSUEIvlq2QPmQd7of/ecMu/kMF0k2NOsnxJ97U/X/LJQhu5l1bg/?=
 =?us-ascii?Q?32fcRRgTxYyJJtCJYpEHRRDoa8Z1VMN4qKkeCxUKXAFPHb6rlZP/cCrpKNXK?=
 =?us-ascii?Q?Qoud2DM45p+T2JEN3zIJl4wWu+XkkRv/E4vykjEFG/dY7V8tH3Ka2v9zGJ5K?=
 =?us-ascii?Q?VcySZBM40CfDZv3T1YOk1N7IYYtu13SAMf2wnIWNcriNbavzYn1at3F2vcCx?=
 =?us-ascii?Q?gx6qWnc1F83vLGViHQ1J5Q6p57uy3dMoxjRQnsCC5e8FyCBtYr1hVwbfEeSP?=
 =?us-ascii?Q?opoqncI36eTl03Yforh3NEbiDPptprEl3aaHedibHZ/cfKKMn3WCLFwkez93?=
 =?us-ascii?Q?Lm/PgHzoN0XYg6SfWGT0H3eGrFZVaYRMC5jXmS/QY2MMFeu3UPVcgHJJYGqk?=
 =?us-ascii?Q?Q4VmqQypAgniQMpLqQ8MHZhre72jjaEs5gXH8xcsIRaGakRzBGEQnabQlGes?=
 =?us-ascii?Q?aMJw6xjw8dIRaHoMdzIN2swdaly1wGM=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bcb7e2e9-763a-4c81-574f-08df5c3431d3
X-MS-Exchange-CrossTenant-AuthSource: BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 11:52:15.5308 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1nvzIZ2NyViIATShluQhIJtYHELsXZyr70eS6U/DSREOJ6pGUnjaOhHTU+2eksPT9mhXR2Zz631Y9OHFWp6wom87AKIVrb41hblR77Wrv2E=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BJXPR01MB0581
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

yt8521s_config() and yt8531s_config() set up the RGMII clock delays
whatever the interface is. ytphy_rgmii_clk_delay_config() handles only
the four RGMII modes and returns -EOPNOTSUPP for any other, before it
writes anything. Both PHYs also run in SGMII mode, so with
phy-mode = "sgmii" their config() always fails: phy_config() returns
-EOPNOTSUPP and the MAC driver cannot bring the link up.

Set up the delays only for an RGMII interface, accept SGMII without
them, and keep returning -EOPNOTSUPP for any other mode. Linux does the
same in yt8521_config_init(), which serves both PHYs.

Fixes: 1b45d980f4bf ("net: phy: Add driver for Motorcomm YT8531S Gigabit ethernet phy")
Fixes: da53e0329060 ("net: phy: Add driver for Motorcomm YT8521S Gigabit ethernet phy")
Signed-off-by: Joshua Yeong <joshua.yeong@starfivetech.com>
---
Changes in v2:
- Return -EOPNOTSUPP for modes other than RGMII and SGMII (Jerome)

 drivers/net/phy/motorcomm.c | 20 ++++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/drivers/net/phy/motorcomm.c b/drivers/net/phy/motorcomm.c
index e1630e1c229..2ed47965864 100644
--- a/drivers/net/phy/motorcomm.c
+++ b/drivers/net/phy/motorcomm.c
@@ -1168,9 +1168,13 @@ static int yt8521s_config(struct phy_device *phydev)
 	if (ret < 0)
 		return ret;
 
-	ret = ytphy_rgmii_clk_delay_config(phydev);
-	if (ret < 0)
-		return ret;
+	if (phy_interface_is_rgmii(phydev)) {
+		ret = ytphy_rgmii_clk_delay_config(phydev);
+		if (ret < 0)
+			return ret;
+	} else if (phydev->interface != PHY_INTERFACE_MODE_SGMII) {
+		return -EOPNOTSUPP;
+	}
 
 	if (priv->flag & AUTO_SLEEP_DISABLED) {
 		/* disable auto sleep */
@@ -1233,9 +1237,13 @@ static int yt8531s_config(struct phy_device *phydev)
 	if (ret < 0)
 		return ret;
 
-	ret = ytphy_rgmii_clk_delay_config(phydev);
-	if (ret < 0)
-		return ret;
+	if (phy_interface_is_rgmii(phydev)) {
+		ret = ytphy_rgmii_clk_delay_config(phydev);
+		if (ret < 0)
+			return ret;
+	} else if (phydev->interface != PHY_INTERFACE_MODE_SGMII) {
+		return -EOPNOTSUPP;
+	}
 
 	if (priv->flag & AUTO_SLEEP_DISABLED) {
 		/* disable auto sleep */
-- 
2.43.0

