Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D33A9606A31D
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 16:28:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=L7poBv2Z;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=eu2wK8b4
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id B12C760C07;
	Tue, 15 Dec 2026 16:28:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vFMAzjgQC1Qc; Tue, 15 Dec 2026 16:28:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8083A60C14
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797352128;
	b=Q9RSyC4jZ++hM26XZ5PHoa1mN4KBqjK1yZ4PVolSJz5d2kv7wwY3UtU/9rqQ2SvBHbN9
	 N2pKtpC+yle14o1LigiR7ayH1drWhLi9mladaXFnrngV6lZ+P8qoJLsLvAQoS9eBqYSDc
	 RKymZ+DPfQVMswrgAH4PNnhW+K4bQG14WLR7icIEKdCWeSYbOc6+sTM98oy/Ji6eSHIrt
	 LkLkMyOu8Ta3RhWqIVcK+D7QwIBYVoXkYUZywpKYIGqGXdvexVWD28abakZyN6G0F58yK
	 +66Cpn3W/XTkdW3Pqiw9mVTHHi1/At2p1NJiQbIui7mA2viZ8mruzupA5cEMfKUc4RA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797352128;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:X-MS-Exchange-Authentication-Results:
	 Received-SPF:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:CC:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Originating-IP:
	 X-ClientProxiedBy:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-LD-Processed:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=ylTO9wkO00kIBth2IJ9VThyh6T1I/Nk7rRWicFvmGy8=;
	b=ojp24YeuyBC/BNokqlHYUJwf40Lvtk3PWqKZeGtGz9aqA/IzstGnlwn2DMXum0ev7+PZ
	 MfTpyRrq+OLiRDIzVORhRttF1kCVdr0RTscE6SxsmjGfsnJEHFQkmXOdHn3pAqM/9cf7q
	 OSipZ2VxpC02LR4ATveBU0UJRPx8goUOkkcUmikP2AlkUBm/un6T1P3KPixBApsEmK0vY
	 O+06ausOp6lrGlQTx64Bp8hIiXpRT33Wb+0p2Q3scruYPHXomCGxSGxM3I46/xc7xnG3E
	 2o3+lTFpSUekvZ1hqVmsmQsxkmiO7j7X66IebBI4OIyKXW+nccvKfTNk0uCtr8zqoCQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=eu2wK8b4;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797352128;
	bh=ylTO9wkO00kIBth2IJ9VThyh6T1I/Nk7rRWicFvmGy8=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=L7poBv2ZOXX1v1dulTrB3UAS3JhZLAymOsMzKfqOJtFY6beNOC72S6X3Vi1ObXAaC
	 fKZBTmakboIcebZUkumzWooUTvJov0PqgkI8o5n2gQ8pDpDYUm8WSG1gxV3CvI9yVm
	 9zzJmroqQOBJaxao8KPqE1AwtZjipNxoF9cneEE14OKGHsKpXlr6WNja9SAc0/UqMV
	 peqZi+fPV98u3BVv6Be7od4U4WvHGNc1epU4e1NuIE/NLzxy0De44YFnzgOtUuqS3Q
	 CJGN6EDs28UWrM87gU4gaDontVYP1U60o3NkKbBU4g9gJHXgArzgOQnmPZgrteBltx
	 1SBWl5g1qkisQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8083A60C14;
	Tue, 15 Dec 2026 16:28:48 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 80A4A13C
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 16:28:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 7DAC160C14
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 16:28:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TvzWbSAo-tyc for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 16:28:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B8F8860C07
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c201::6"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c201::6;
 helo=am0pr02cu008.outbound.protection.outlook.com;
 envelope-from=patrice.chotard@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=eu2wK8b4
Received: from AM0PR02CU008.outbound.protection.outlook.com
 (mail-westeuropeazlp170130006.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c201::6])
 by smtp3.osuosl.org (Postfix) with ESMTPS id B8F8860C07
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 16:28:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ylTO9wkO00kIBth2IJ9VThyh6T1I/Nk7rRWicFvmGy8=;
 b=eu2wK8b4opFyXxTRyLlpsZ+6PVMrtfii1jbFTyUHizpYvKbkh5UqAj/2CaHwzbxnE/wsuWdniM2XKPMXlda43t6PAQfst5TM8a2fx8s6+6WPj7e4sI3S4mfF80+N3u7ABU49O5LLmrH97lmBiSt9PK2C37sjfWLDDGJmHDmlNQ/pmjGOnAZKzrqYgpx8E7B09KTFBpIhAqUurbzMJbP6GRNxUfBjILbWbUBGPdo1Kgf+xZoenX8BdVjt6XLuOgixGPk8PvJ6y6h9G8xOdoBQEqIOtOOXIAdfXrRecaSFfi4zCi8r3fBn4FgHSooaPYfVprk/a/OE8wap1bBAQMU67g==
Received: from PAZP264CA0159.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:1f9::23)
 by GV2PR10MB6622.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:150:b6::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.6; Tue, 15 Dec
 2026 16:28:34 +0000
Received: from MAD0EPF000008C4.eurprd05.prod.outlook.com
 (2603:10a6:102:1f9:cafe::64) by PAZP264CA0159.outlook.office365.com
 (2603:10a6:102:1f9::23) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 16:28:34 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 MAD0EPF000008C4.mail.protection.outlook.com (10.167.241.200) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 16:28:34 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 17:30:07 +0100
Received: from [10.48.87.93] (10.48.87.93) by STKDAG1NODE1.st.com
 (10.75.128.132) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 17:28:32 +0100
Message-ID: <7cbbe804-20d3-4896-a18f-228336c9a050@foss.st.com>
Date: Tue, 15 Dec 2026 17:28:32 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 00/29] Add Engicam MicroGEA-STM32MP257D-RMM board
 support
To: Dario Binacchi <dario.binacchi@amarulasolutions.com>, Patrick Delaunay
 <patrick.delaunay@foss.st.com>
CC: <michael@amarulasolutions.com>, Yannick Fertre
 <yannick.fertre@foss.st.com>, <linux-amarula@amarulasolutions.com>,
 "Alexandre Torgue" <alexandre.torgue@foss.st.com>, Anatolij Gustschin
 <ag.dev.uboot@gmail.com>, Andrew Goodbody <andrew.goodbody@linaro.org>,
 "Casey Connolly" <casey.connolly@linaro.org>, David Lechner
 <dlechner@baylibre.com>, Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Johan Jonker <jbx6244@gmail.com>, Kory Maincent <kory.maincent@bootlin.com>,
 Sumit Garg <sumit.garg@kernel.org>, Tom Rini <trini@konsulko.com>, Yao Zi
 <me@ziyao.cc>, <u-boot@lists.u-boot-project.org>
References: <20261203171852.62649-1-dario.binacchi@amarulasolutions.com>
Content-Language: en-US
From: Patrice CHOTARD <patrice.chotard@foss.st.com>
In-Reply-To: <20261203171852.62649-1-dario.binacchi@amarulasolutions.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE1.st.com
 (10.75.128.132)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MAD0EPF000008C4:EE_|GV2PR10MB6622:EE_
X-MS-Office365-Filtering-Correlation-Id: 618c852f-2f8a-44ef-abd8-08df5ac876e4
X-LD-Processed: 75e027c9-20d5-47d5-b82f-77d7cd041e8f,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|7416014|1800799024|376014|82310400026|18002099003|22082099003|10067099003|261026121527099003|261028144727099003|261021123027099003|261021121427099003|261022075727099003|261026140227099003|261102123227099003|261022105027099003|261009223027099003|11063799006|56012099006|13003099007;
X-Microsoft-Antispam-Message-Info: t3qGXZu/k5e4IftCIWK94MmQIDWXmiesL0TbJllFNna/sHf1yUcex2yex+tutJzAiDlApuq3nYo537JprzP5Uy9sIq63dGactwo1UHvpg9G+TU18M+ESobHFXUuOuWucKPINdgYHPyTctOuXUS/giaKYzqQ16HZG1nuCoZN/jBGg5MTCCJ5sjdcJ/wTzFQWVddE/WbK3WW65FYjJIb4EKCGmxXvSNzSNTTaR5FYIUWUVxshPXQdR/DBqHjEeUQzk9fsXQ+n6gcURA8PT4nfpzqAaEG58aZToJC0ogQXEcpsnK/FsRoVPx8juqfW/TKPGSbX+6U5EiKW1Mkze9MCQS5awfZboQRlSTp50Mx+kPszPn7U2PlTf+BKLbFlyNPeKNoIfXRAma+csP6NxoEpRM/0iG7NO5U3j8dm4r5Emk2s2BdLD8hoSLF6aO88sRRfQdc4fRaFJB4yqF7v4Qom6Zo40Cq0s4zL5wIwSyktBGycrBeEiXnP4vANN7ydWfdlgFHVzyH4tKNXRkXitA11k6l82uhDWe52rW7hhmYmWU1MaFjBml3IYLpZOTrxHxbxpQCnYFjLfU5Ok/b0WWrgheM6EvkpICGMJzC4nsjg0BvytppIiJLLyAa2eZwc8f8YX/0wrY7SivcsanCTbs2VwXtkAb3W88BSy1hK57RbVFbo=
X-Forefront-Antispam-Report: CIP:164.130.1.60; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(7416014)(1800799024)(376014)(82310400026)(18002099003)(22082099003)(10067099003)(261026121527099003)(261028144727099003)(261021123027099003)(261021121427099003)(261022075727099003)(261026140227099003)(261102123227099003)(261022105027099003)(261009223027099003)(11063799006)(56012099006)(13003099007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 9Kcm0vS0DoKazCVEgmnf+yvytBJBJWc25yvxFlV3TjGFMSyyUo2QBtIzQjXhbO4/uLtQEdgc24Z88/eiesxsAtI50q62Sfn3IOKNEJx88U3JgSYPsthRerL61VjOLSR/stNRl/j7jlPBHYFNNBmwxVwZAf55BnMOK22n8Y+EtLhYLL2DbOhrLwhBvI0V1KX1H5NkX955U4AV5QwrohrTHHS1PQcGJL1jiJThWVaOIJpBoCoLe4MOsWMKg5y3KKsMm3vQ041su2+2IX+0PfDZ8P1XMzOtmJyO/NXpz/WhksTI3IQxNh0xAq9iRZTNjLq4FSzocq4L2rGNiEys23jy0grcV2gJWRy1TIx9RauaUz5kg1nQSEBSA7IXvIjRlamDng+xExRuRpBekiXbzjuDkICvStCx4Vav2GtO7tem3Sg2i+9L7MDzGtSCu7wAzbP9
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 16:28:34.3482 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 618c852f-2f8a-44ef-abd8-08df5ac876e4
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.60];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: MAD0EPF000008C4.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR10MB6622
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/3/26 18:17, Dario Binacchi wrote:
> This series adds support for the Engicam MicroGEA-STM32MP257D-RMM
> board, with its RGB and LVDS displays and the FWU A/B update.
> 
> The first patches pick the board devicetrees, merged for Linux v7.4,
> from devicetree-rebasing. Then come the refactors moving the STM32MP2
> environment and FWU support to the SoC code, and the board support.
> The displays are described by the upstream overlays, which a new
> option applies to the U-Boot devicetree at build time. The bootph-all
> properties of the board have been sent to Linux [1].
> 
> Tested on the board, booting from the SD card and from the eMMC.
> 
> [1] https://lore.kernel.org/all/20261107141353.2228391-1-dario.binacchi@amarulasolutions.com/
> 
> Changes in v4:
> - Select the LTDC kernel clock by default, as it is also needed by
>   the DSI bridge
> - Add Co-developed-by tag
> 
> Changes in v3:
> - Add Reviewed-by tag
> - Add Reviewed-by tag
> - Add Reviewed-by tag
> - Add Reviewed-by tag
> - Select the pixel clock source only on st,stm32mp255-ltdc
> - Add Reviewed-by tag
> - Add Reviewed-by tag
> - Add Reviewed-by tag
> - Add Reviewed-by tag
> - Add Reviewed-by tag
> - Drop the patches applied to u-boot/main
> 
> Changes in v2:
> - Add Reviewed-by tag
> - Add Reviewed-by tag
> - New patch
> - Simplify the comments
> - Apply the upstream display overlays to the U-Boot devicetree instead
>   of describing the displays in the -u-boot.dtsi file
> - Do not leave the LTDC RGB pins configured with the LVDS display
> - Drop a redundant comment
> 
> Dario Binacchi (29):
>   dt-bindings: arm: stm32: support Engicam MicroGEA-STM32MP257D-RMM
>     board
>   arm64: dts: st: add power-domains to sdmmc1 on stm32mp231
>   arm64: dts: st: add power-domains to sdmmc1 on stm32mp251
>   arm64: dts: st: add SDMMC2 support on stm32mp25
>   arm64: dts: st: add CAN1 support on stm32mp25
>   arm64: dts: st: add i2c1 pins for stm32mp25
>   arm64: dts: st: add ltdc pins for stm32mp25
>   arm64: dts: st: add can1 pins for stm32mp25
>   arm64: dts: st: add pwm2/pwm4 pins for stm32mp25
>   arm64: dts: st: add sai1 pins for stm32mp25
>   arm64: dts: st: add sdmmc2 pins for stm32mp25
>   arm64: dts: st: add spi1 pins for stm32mp25
>   arm64: dts: st: add usart1 pins for stm32mp25
>   arm64: dts: st: support Engicam MicroGEA-STM32MP257 SoM
>   arm64: dts: st: support Engicam MicroGEA-STM32MP257D-RMM board
>   arm64: dts: st: move Engicam MicroGEA-STM32MP257D-RMM display to an
>     overlay
>   arm64: dts: st: add Engicam MicroGEA-STM32MP257D-RMM LVDS display
>     overlay
>   arm: stm32mp: stm32mp2: move boot device environment helpers to SoC
>     code
>   splash: make splash_video_logo_load() available to boards
>   arm: stm32mp: move FWU multi-bank support to SoC code
>   configs: stm32mp25: move FWU A/B boot environment to common settings
>   video: simple_panel: add Ampire AM-1280800W8TZQW-T00H panel
>   video: stm32: ltdc: select the pixel clock source on STM32MP25
>   boot: extension: allow longer overlay file names
>   dts: support applying DT overlays to the control DT with OF_UPSTREAM
>   board: engicam: stm32mp2: add MicroGEA-STM32MP257D-RMM board
>   board: engicam: stm32mp2: add splash screen
>   board: engicam: stm32mp2: support FWU A/B bank bootup
>   board: engicam: stm32mp2: enable simple framebuffer for the splash
>     screen
> 
>  ...m32mp257d-engicam-microgea-rmm-u-boot.dtsi |  38 ++
>  arch/arm/mach-stm32mp/Kconfig.25x             |  17 +
>  arch/arm/mach-stm32mp/Makefile                |   1 +
>  .../arm/mach-stm32mp/fwu.c                    |   0
>  arch/arm/mach-stm32mp/stm32mp2/Makefile       |   1 +
>  arch/arm/mach-stm32mp/stm32mp2/env.c          |  82 +++++
>  board/engicam/stm32mp2/Kconfig                |  12 +
>  board/engicam/stm32mp2/MAINTAINERS            |   7 +
>  board/engicam/stm32mp2/Makefile               |   7 +
>  board/engicam/stm32mp2/microgea-stm32mp2.env  |  13 +
>  board/engicam/stm32mp2/stm32mp2.c             | 340 ++++++++++++++++++
>  board/st/common/Makefile                      |   1 -
>  board/st/stm32mp2/stm32mp2.c                  |  71 +---
>  common/splash.c                               |   4 +-
>  configs/stm32mp25-microgea-rmm_defconfig      | 129 +++++++
>  drivers/video/simple_panel.c                  |  19 +
>  drivers/video/stm32/stm32_ltdc.c              |  52 +++
>  dts/Kconfig                                   |  10 +
>  dts/Makefile                                  |   2 +
>  dts/upstream/Bindings/arm/stm32/stm32.yaml    |   7 +
>  dts/upstream/src/arm64/st/stm32mp231.dtsi     |   1 +
>  .../src/arm64/st/stm32mp25-pinctrl.dtsi       | 328 +++++++++++++++++
>  dts/upstream/src/arm64/st/stm32mp251.dtsi     |  17 +
>  dts/upstream/src/arm64/st/stm32mp253.dtsi     |  16 +
>  .../arm64/st/stm32mp257-engicam-microgea.dtsi |  63 ++++
>  ...gea-rmm-overlay-am-1280800w8tzqw-t00h.dtso |  67 ++++
>  ...icrogea-rmm-overlay-rk050hr345-ct106a.dtso |  68 ++++
>  .../st/stm32mp257d-engicam-microgea-rmm.dts   | 275 ++++++++++++++
>  include/configs/stm32mp25_common.h            |  20 ++
>  include/configs/stm32mp25_st_common.h         |  15 -
>  include/extension_board.h                     |   2 +-
>  include/splash.h                              |   9 +
>  scripts/Makefile.dts                          |   7 +
>  33 files changed, 1611 insertions(+), 90 deletions(-)
>  create mode 100644 arch/arm/dts/stm32mp257d-engicam-microgea-rmm-u-boot.dtsi
>  rename board/st/common/stm32mp_fwu.c => arch/arm/mach-stm32mp/fwu.c (100%)
>  create mode 100644 arch/arm/mach-stm32mp/stm32mp2/env.c
>  create mode 100644 board/engicam/stm32mp2/Kconfig
>  create mode 100644 board/engicam/stm32mp2/MAINTAINERS
>  create mode 100644 board/engicam/stm32mp2/Makefile
>  create mode 100644 board/engicam/stm32mp2/microgea-stm32mp2.env
>  create mode 100644 board/engicam/stm32mp2/stm32mp2.c
>  create mode 100644 configs/stm32mp25-microgea-rmm_defconfig
>  create mode 100644 dts/upstream/src/arm64/st/stm32mp257-engicam-microgea.dtsi
>  create mode 100644 dts/upstream/src/arm64/st/stm32mp257d-engicam-microgea-rmm-overlay-am-1280800w8tzqw-t00h.dtso
>  create mode 100644 dts/upstream/src/arm64/st/stm32mp257d-engicam-microgea-rmm-overlay-rk050hr345-ct106a.dtso
>  create mode 100644 dts/upstream/src/arm64/st/stm32mp257d-engicam-microgea-rmm.dts
> 
> ---
> base-commit: d1caced3a435607435cb7969e34499051a4ac1e6
> branch: engicam-microgea-stm32mp257-rmm-v4
> 

For the whole series

Applied to u-boot-stm32/next

Thanks
Patrice
