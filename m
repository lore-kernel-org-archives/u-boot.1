Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F283B606A320
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 05:33:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=xReLbnUR
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A9BCF60B62;
	Thu, 17 Dec 2026 05:33:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xKGDdQg7VX3m; Thu, 17 Dec 2026 05:33:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 47AFF60B36
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797485598;
	b=p4P3oY4APzGeaTu9oaA8ntSDxyt0JQnYCXNKuOi/9NRuXraGYOHhiH8vkjtNlcTIEMuw
	 6KzoUW32LXKmGQM7pI7NdZnvb9vVC54rzIUl86KoydbXMeY1zB3z8oTTJA35AvG/6Z3Y4
	 PnvxV36m+yRP6pSrN8V5DTwa+Vc9bkNzwjkQ3ZtR4hSntbSUt6qy6zbXAo4151ARy3g8x
	 Rn48xtOFJwP6RrvIc0ruJ+JYxQnbB2TRepasqhmcDkAp1Y0CO43JymHDI/4JcIdfyAfSb
	 2AqVsbBywQKjpPJMC5aMxRJ/64rvnc/MiSgknJ8mo81Ekvpp7YKBAbmE+mVo+JsSzNA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797485598;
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
	bh=rtpFf8tZBrc3HpDabSg58txrhAy0Y+tW8yNPlAYUodI=;
	b=RKF2TNwk/GLowXkiGmEu3lG+pReTiUNJbfc6sWVAurGVihNm4Md0uDBpnNbzmUcHRK+L
	 YXrw92DmZl10x2hkbmjH/nB9arQawnvIOtXpjAoBNripErqIG/M4/qSdoShzSoaa5QjCX
	 /LPzhOplG32W1JHI6tl4jvb4xN+9bkwnpFJukwgewAoQFkiqtwqKB/cC5zYwPMB5pS+Uf
	 lqAFZJsTDk1VZVNY9KdG8wGKPJ/fE5A6siWcQIzlbI/21I8nV1afntazE9hykLveIjEsk
	 dehOtATdaTyNybXQI8csHfigwfaF9FY77MXVrHb9cSJsh6BZvzqymshmsLCXc/2Hrcg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797485598;
	bh=rtpFf8tZBrc3HpDabSg58txrhAy0Y+tW8yNPlAYUodI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=xReLbnURjtuZWvYsUIuX4XXWKPags/S79IJuWAS8qU2V4VANV7cfIhM7D9halM98x
	 GFEoEoNaA/5rwR6ajC/t3ZJtn3OJGuMIkd0kWkMfHaXhQ5hxa8rg14GxgAy33ExR+F
	 X6WFsPPu7ji+IPfGviHyJmJfSBWp2ZMDhL/NP2gbVUzsLCRbRoN/ZWBZsT4CT4CzXC
	 OiE/1RNx329vV2HxWAdx5hcxuBGG4dpWGkR2+fwkSYVFng1c6I+GUYci0oSs0nEfw4
	 Yho8pTdgP8kedIR4UVITkuGtu7r92wKzyLVTuzkM7K6HaujUf4gZC2YzVDkL9LpGn4
	 MMZ1JRzBbvvbA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 47AFF60B36;
	Thu, 17 Dec 2026 05:33:18 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 32EE61836
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 05:33:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 1846240200
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 05:33:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PF9qQ_ieR1c3 for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 05:33:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org D9E0D401E7
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2406:e500:4440:2::72e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2406:e500:4440:2::72e;
 helo=chn02-bjs-obe.outbound.protection.partner.outlook.cn;
 envelope-from=joshua.yeong@starfivetech.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=starfivetech.com
Received: from CHN02-BJS-obe.outbound.protection.partner.outlook.cn
 (mail-bjschn02on2072e.outbound.protection.partner.outlook.cn
 [IPv6:2406:e500:4440:2::72e])
 by smtp2.osuosl.org (Postfix) with ESMTPS id D9E0D401E7
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 05:33:12 +0000 (UTC)
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18) by BJXPR01MB0629.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:14::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.19; Thu, 17 Dec
 2026 05:33:01 +0000
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 ([fe80::88f8:86eb:a080:3eca]) by
 BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn ([fe80::88f8:86eb:a080:3eca%5])
 with mapi id 15.21.0688.018; Thu, 17 Dec 2026 05:33:01 +0000
From: Joshua Yeong <joshua.yeong@starfivetech.com>
To: u-boot@lists.u-boot-project.org
Cc: trini@konsulko.com, jerome.forissier@arm.com, Frank.Sae@motor-comm.com,
 pro@denx.de, Joshua Yeong <joshua.yeong@starfivetech.com>
Subject: [PATCH 2/3] net: phy: motorcomm: Only program the RGMII delays in
 RGMII mode
Date: Thu, 17 Dec 2026 13:32:37 +0800
Message-ID: <20261217053238.3855619-3-joshua.yeong@starfivetech.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217053238.3855619-1-joshua.yeong@starfivetech.com>
References: <20261217053238.3855619-1-joshua.yeong@starfivetech.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SHXPR01CA0016.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c311:1b::25) To BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BJXPR01MB0535:EE_|BJXPR01MB0629:EE_
X-MS-Office365-Filtering-Correlation-Id: 5d06adf3-dea8-4431-2f08-08df5bff3788
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|52116014|376014|56012099006|18002099003|22082099003|261028144727099003|261022105027099003|261026140227099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info: J53pyMqDt0pxPxjXJL5uzHZqZZvrb8sOnkkLgxredC/vA24lp+oIjQk6nHBWTGLzWgHqWHPh2wMVtj5ijD+QKB6Env1ccrQ6Ab7iXuX+e1TE3my2kPebaWfOLGs9Sx3mxXnqslq0eMDSZ/S4ZlvHPHhi/MyjwJ2sC7Z9Djcps83I/dAc5kMpGV7OaOuCmtzyC6GKOXzyYME1d2F80GvwoIyyGshZepAdlQfYqds6+HHDiCm+vrNwJ3ZfeOTEpAfexrleCB3SbXkBFARvPbmbngO0jzHmbcJEp82BbWT3dhV9ytFNCRGKwyQVXYrOpEmHdFeRyT/JLY7gf999LR6a4XOgbqAyENeYeirtj4hkMFUjLrEuKCbi10GjvlvyKOhea+WwbZokaBMmC8hFrt3kLuHPU8Btj1tkh7vlPC5C/JT5lx+Tidk+/YQRtr2o8j2bXi32vl+jD7H7rXfOQRJInth3jAZobwkoR0cVHDpG1LqZbqyG2Beep2jlBjug7lgdwAUBg4kdw+kC0ks8kriz6yCuXJB9kfGh/rC/M4ZBclHF9D76+zn+5NOnKhhluIU5
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn; PTR:;
 CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(52116014)(376014)(56012099006)(18002099003)(22082099003)(261028144727099003)(261022105027099003)(261026140227099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(38350700014)(10067099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?nkicdAmsyNDoUPvS9d0fl1TRZ0lZhGt8BgZ+Yoy7Vgm3zC20iKcUHhLqZ/YX?=
 =?us-ascii?Q?g7pp9UclZZrzKbMS/g1t03x27RlVzucQ7BVKWYcJnr8IEJ2hk4xsNUoEXoCw?=
 =?us-ascii?Q?tYy7p9ZEfyIaghswkaXyZ4ucXiW2NJ6BauQTm1tQSwy2exoDtiRe4O81dN+M?=
 =?us-ascii?Q?3GC2opHX34nkxltTTD6rtqg8w9L4j73NqKSwr8onMUhusaf1YQVt/cedO4gS?=
 =?us-ascii?Q?AzUgOMfQq6oqZddbkLIrYOHwi63XqXaGViNFVzjywTEIRSFIQ11op2UiniJM?=
 =?us-ascii?Q?TN5lvPFneOZ8cMguhVXtQ3ePtb17SUMmi2T2mAGHERUMPGux5zy8bwxBmqTc?=
 =?us-ascii?Q?HS7cWcvh6VheoFobve/1xgZAL+eE2M6KHat9DmgI0eXgHouDtZ1pua6xvPik?=
 =?us-ascii?Q?3K8NTZYX76pPoGssi2/6UzsAfsF0MGt8W0vAaT9+mnaxlhfPbuQDU2Sl7orM?=
 =?us-ascii?Q?aZPvuaASOlfzenavIQNqGq6XTQFoxCblvTW5eD/zlAajX/Hu2AL6ST3/mXAv?=
 =?us-ascii?Q?sn0sfQ3Ha9iP5o7t/cl0K7Jtbly2LZBO59C3o+wh3JPGJnKxPO9wKeKvtqrC?=
 =?us-ascii?Q?vWVUzPEM6Rn7zT0ev+WrCOgcolTgRrJhm3bNAz8BSt3DSCngrMrzom0WZhJD?=
 =?us-ascii?Q?gyk9vZBw+xJINOM0+vk8GnV/c4MvbQC15QMg/jW7tw2Vw00hqord2xEp1ywu?=
 =?us-ascii?Q?sJStd5VlAl8BPiokWbY5aTAbI3YDm/AQg1HOv8ELXPJDRjTUg6FK3S+93p+T?=
 =?us-ascii?Q?wyS8ObScHj4JWiIyIcf0FFMFjSm/C07nn8klo7LPaTt9NE57UnqGCK99o5Ba?=
 =?us-ascii?Q?3FrXW0/Xtv5Kd0DLgLrE080AY36z4kGER1uHPn8GO0Mqmdgk4R08sBaVqgUs?=
 =?us-ascii?Q?3yL9Tw0IE1mX9irjtxCs1dtsUe+vFyM2I4qdFGK8qYXKgXkv0MB3iQ5F/bSS?=
 =?us-ascii?Q?FCePxuehh69sVJsrQ384EudtthBIDUAvsfAN5mHNWKTczCutKhaMmiSvoswB?=
 =?us-ascii?Q?SPDl3vhu8Z8hSmo9TxvbF3A+W7y0QnZqakGyHwWr5ccll0VTGb+YYcLXDONe?=
 =?us-ascii?Q?Fbxw+Ge1UfJFRaAv3PKVKyPO0pH8rLXtn3+Q20ymThHjgiamn0cKkMCik1tm?=
 =?us-ascii?Q?K8oez1CPbMkLadlNO6WpFn4adVSM8oNyu5YuasKnD4V82eUhNcrbscI9MSbW?=
 =?us-ascii?Q?wl932CiAFJB6rSd74ltxhHi9jAg6yKFfsx3kqQSp6/h2aSFtrG8ihUBBX110?=
 =?us-ascii?Q?IEwDGzkfn2lbQImpcs1fAh+4XVLKXPeUJW1CKws9aVt4UEs8QbzA+9YFUYXm?=
 =?us-ascii?Q?OIYHnopL+cQySkZ8fgz5pNEvZCRVgIfygN0Q2Y8kfAYfkkopDcHSg7l9Q2Op?=
 =?us-ascii?Q?HuuLWS5K5o480pjJAqG5dIj+38DuekovPawLCI+Bo8ZIHIqfP5yUVIyjju6L?=
 =?us-ascii?Q?Rg6A8jUHrHnXloqWvbvUP3L/cgkAkS4HJgIxdju5ZoIlI53V5ZUOtG8UNhsJ?=
 =?us-ascii?Q?SMs6nHQYJSquPBNvzQ7mwZ4YnOue/tw9T1bhXBLWdehbh476DcXF4aKrywN0?=
 =?us-ascii?Q?JmnbmbZp7SUeNXsLS0ZCGMEtJiRY1O5Vnrr6Zdj+fyo4gwV+UyNKMuxSjOvc?=
 =?us-ascii?Q?uFhZvjAyxFbqql296clWxDrT5zRLZMdaZyWzdN0SQa4Az7hMl10IvIHSW8N0?=
 =?us-ascii?Q?stdXlCLqrxUUvP5R34WFpUw2Rq/CyVz5Um5Z1UjyXnCWKfZ+WCx0C7Gm+hsA?=
 =?us-ascii?Q?jMU2GSMPUOX3TDRpi3P/68eY/ahS/eI=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5d06adf3-dea8-4431-2f08-08df5bff3788
X-MS-Exchange-CrossTenant-AuthSource: BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 05:33:01.8109 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: priCjrSPtHjYBsR+sWZorJmhsjscbUkgNVhid1ffh0i7BrGig2P2n0MoObUqducrvOBewH2MMKm/g1gARpeUi65q3qN8+Ns+JNt3jTH81eg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BJXPR01MB0629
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

yt8521s_config() and yt8531s_config() set up the RGMII clock delays
whatever the interface is. ytphy_rgmii_clk_delay_config() handles only
the four RGMII modes and returns -EOPNOTSUPP for any other, before it
writes anything. Both PHYs also run in SGMII mode, so with
phy-mode = "sgmii" their config() always fails: phy_config() returns
-EOPNOTSUPP and the MAC driver cannot bring the link up.

Set up the delays only for an RGMII interface. Linux skips them for
SGMII in yt8521_config_init(), which serves both PHYs.

Fixes: 1b45d980f4bf ("net: phy: Add driver for Motorcomm YT8531S Gigabit ethernet phy")
Fixes: da53e0329060 ("net: phy: Add driver for Motorcomm YT8521S Gigabit ethernet phy")
Signed-off-by: Joshua Yeong <joshua.yeong@starfivetech.com>
---
 drivers/net/phy/motorcomm.c | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/drivers/net/phy/motorcomm.c b/drivers/net/phy/motorcomm.c
index e1630e1c229..5ce4c1535bc 100644
--- a/drivers/net/phy/motorcomm.c
+++ b/drivers/net/phy/motorcomm.c
@@ -1168,9 +1168,11 @@ static int yt8521s_config(struct phy_device *phydev)
 	if (ret < 0)
 		return ret;
 
-	ret = ytphy_rgmii_clk_delay_config(phydev);
-	if (ret < 0)
-		return ret;
+	if (phy_interface_is_rgmii(phydev)) {
+		ret = ytphy_rgmii_clk_delay_config(phydev);
+		if (ret < 0)
+			return ret;
+	}
 
 	if (priv->flag & AUTO_SLEEP_DISABLED) {
 		/* disable auto sleep */
@@ -1233,9 +1235,11 @@ static int yt8531s_config(struct phy_device *phydev)
 	if (ret < 0)
 		return ret;
 
-	ret = ytphy_rgmii_clk_delay_config(phydev);
-	if (ret < 0)
-		return ret;
+	if (phy_interface_is_rgmii(phydev)) {
+		ret = ytphy_rgmii_clk_delay_config(phydev);
+		if (ret < 0)
+			return ret;
+	}
 
 	if (priv->flag & AUTO_SLEEP_DISABLED) {
 		/* disable auto sleep */
-- 
2.43.0

