Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 431C4606A31A
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 14:21:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=DC5gEMYx;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=FSwS0mAT
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 141D04029B;
	Fri, 11 Dec 2026 14:21:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QEYOSzlSam4P; Fri, 11 Dec 2026 14:21:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 55D2240AD6
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796998889;
	b=TJE6OIVMuyH7KfKm5L2ArJ1UltF0XEJJIKyEjCTDY1+icNISQHvIutfGScye/GpZN+z5
	 ICNFTeRN6aVW825RztyuUNnSfVbb4o9wOWimRH2I+Y6FXYJb54ehcGRhQZOnrBYMKMN9C
	 4AXmU56y1PgeDBoF/gKc80aHu4Ft6Nrt2EQ9xcCiUTn8GqCnX5Ql57+YO9B1v9V2lEMm8
	 xv0h/Vm4vgJT/el9V85hIjOAK308K2sQNXRgDwUuFolR2M7nH5QVLt6zzfgZaBm7Wz4ky
	 c9jAeQzGdq6VDQ74gnit7cF6L5suHKbWTlXLGomBj2H+VDlk+Ca1Qm6YXAOH+iMZqDg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796998889;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:X-MS-Exchange-Authentication-Results:
	 Received-SPF:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:CC:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Originating-IP:
	 X-ClientProxiedBy:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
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
	bh=TCAa20gC6dACXCXjb/EIQOcPXrvclfsO5DVlpjYrGFY=;
	b=OE+5eP4XUNEcBBdbyGqfFY/K6mMlQnroQ2U3kq8smP338YTN4lUScjbyZeq2x8D48w/5
	 mgUU/hmdNavMHreBdir8J28n62OCUL6u5Jb/V43Z//D4NVFKv8g8ab70KEUtJVNpY1cNa
	 F+3DDNeGoKhY8IL15vXmWzbFVbJmJQtmO8aNIBckDxr2YXBbLxiGyneGq6TpUr1jZuCrv
	 2r0w4E8fpVzMcyzOBGbxTCPpOi9Z/NBJlnrgnsiNqqc7IkNNb8Q7lD19VjPeSJLgmkPKX
	 bchIJ89S6Is+Hn84ieNjHr2oK5aCuu8qZ6InKoMlNKvR5rgUGM5dzkE9xbBfCv+JcAQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=FSwS0mAT;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796998889;
	bh=TCAa20gC6dACXCXjb/EIQOcPXrvclfsO5DVlpjYrGFY=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=DC5gEMYxv9mhwHGguRT3DPndQ/hJXTVryMric9qk2henaiSYqk+gIdPxmlOnT2tmK
	 s6V/wsBfUXDgkU2l5yEeSkYgTASK3Nk3ajf7prPrOwQF6rtlkBad0Ei4YX9sSn3A5w
	 7yj2bjEtezeMNXAO5LdU8+NUXstud3MlmqEUc89RbSBMRzYyJ4fFUYfV0fjY+xVai7
	 dApBjDUzpWUpyfB3ZvhpGbFIRvLt1bgVJwA5dpuEkvcgxX0E29c7JNRgu5kHTz4DKs
	 ABJuwYDkR4z1bLEu197aGuZ0yQg+SuEYtb/rRfAHj9Z+dxemG65BWF9WhmfJ41MLDI
	 VNP07bEF9mBow==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 55D2240AD6;
	Fri, 11 Dec 2026 14:21:29 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 3D7A21BF
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 14:21:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 2F36540AD6
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 14:21:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sz0xQwh5b1Jx for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 14:21:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org DC4DB4029B
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c20f::7"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c20f::7;
 helo=osppr02cu001.outbound.protection.outlook.com;
 envelope-from=patrice.chotard@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=FSwS0mAT
Received: from OSPPR02CU001.outbound.protection.outlook.com
 (mail-norwayeastazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c20f::7])
 by smtp4.osuosl.org (Postfix) with ESMTPS id DC4DB4029B
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 14:21:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TCAa20gC6dACXCXjb/EIQOcPXrvclfsO5DVlpjYrGFY=;
 b=FSwS0mATu9HSdhzCYgCjaSVoGSHQ+mXQyXxj9rIslzTLbyHGQ4JPQfsyO6m/kdF0/9QPAD5rHafP04Ukoq+K7AoPnKgrSTpxt9SmV01zEQQ0xI/TCTcmmlE1+YexRojJf01rpxg/RUfD89VfxwYS7Y8JZhY8Jta9posNCeIn8fItuvv+t+i5hJIWJKKWvZpydPSfSOyg0tXMOfT2WlTbUqVuxc5je/yUX+O4mHaM0/bf7VV9hXMeSZ8JIp0t1aryQF5hVhKcOhVRGDg9uvdLs7G8F8CrR1FLVjRsDOBiLLokrIcOcwGgsLTZAKVlNFEkjiNbwj1Eny6GNurrRHSB+w==
Received: from AS4P192CA0008.EURP192.PROD.OUTLOOK.COM (2603:10a6:20b:5da::6)
 by AMBPR10MB9903.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:762::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.0; Fri, 11 Dec
 2026 14:21:21 +0000
Received: from AMS1EPF0000008D.eurprd05.prod.outlook.com
 (2603:10a6:20b:5da:cafe::3e) by AS4P192CA0008.outlook.office365.com
 (2603:10a6:20b:5da::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 11 Dec 2026 14:21:21 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 AMS1EPF0000008D.mail.protection.outlook.com (10.167.242.84) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 11 Dec 2026 14:21:21 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 11 Dec
 2026 15:22:32 +0100
Received: from [10.252.5.148] (10.252.5.148) by STKDAG1NODE1.st.com
 (10.75.128.132) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 11 Dec
 2026 15:21:19 +0100
Message-ID: <3ecf7791-5327-454f-a2bc-87f3f0a6c4de@foss.st.com>
Date: Fri, 11 Dec 2026 15:21:19 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/3] STM32: PINCTRL and GPIO fixes
To: Linus Walleij <linusw@kernel.org>
CC: <u-boot@lists.u-boot-project.org>,
 <uboot-stm32@st-md-mailman.stormreply.com>, Tom Rini <trini@konsulko.com>,
 Billy Tsai <billy_tsai@aspeedtech.com>, Patrick Delaunay
 <patrick.delaunay@foss.st.com>, Antonio Borneo <antonio.borneo@foss.st.com>,
 Marek Vasut <marek.vasut+renesas@mailbox.org>, Fabien Dessenne
 <fabien.dessenne@foss.st.com>
References: <20261210-upstream_pinctrl_gpio_fixes-v1-0-6994e8ba4faa@foss.st.com>
 <5351e12e-dae1-4a40-86e8-0031adacd04c@foss.st.com>
 <CAD++jLkt1SnZrmfzKWetcSqGL+zAQ0QXGxoXLxMFcr=yNb4G-g@mail.gmail.com>
Content-Language: en-US
From: Patrice CHOTARD <patrice.chotard@foss.st.com>
In-Reply-To: <CAD++jLkt1SnZrmfzKWetcSqGL+zAQ0QXGxoXLxMFcr=yNb4G-g@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE1.st.com
 (10.75.128.132)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AMS1EPF0000008D:EE_|AMBPR10MB9903:EE_
X-MS-Office365-Filtering-Correlation-Id: 9adf61b2-4544-4850-3fd4-08df5792076c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|36860700016|1800799024|23010399003|82310400026|11063799006|4143699003|261009223027099003|3023799007|22082099003|18002099003|261028144727099003|10067099003|261026140227099003|261022105027099003|56012099006;
X-Microsoft-Antispam-Message-Info: Se8aeoNVFM9CZDLZTbe73cb09C76zjad4e8IvFlA57V3C5Hcie+uudDoWOunr4WVVxpt88mzgbnaKGKrQzMov79Gd6AQZjMS5W6kInEX8HdvadaH/OYMLkJCh5G8Gh7N9/8KwsEnblQ4P3o8HnIbGqMl9yHLu58WhfQem5pLRou4grZvxa/FUo8Hz5BYIymtnfFiltX645o/7dMcicBchZxC3JNauvDOBtRjsurykzgth1DrPvkXsDESl9WG1O/dR7mFuTA4h4Bfp8gVB3gtFAKq3KEdl6yNwJuRyWroU8K4cN3mbC4cMnfs8r3gMbthWOVR3uW+o6pfPHP9gL8S6SOWdtzCD2mOt677BeZ3XG+dtDamCssrnLao1i/EJceWIYNP6CptCPnU0vFOnACsJ9KapBwse2+oARZNCuLn8x+LtcL6CeBkfo9dk/y2DZPVbENr6dc3W1WBCAYPFuXiNI4y1t1GlkJRPrXOWcpumpeIMgg74KXpjWto+KjPCcm/TJIzthERFI9HKhLF7/Y8R4KCh5IBvC2KLOIUIrpbfOk+z0+IjbLhfqyKcgSPoAPQJJKUaBAgpAsLRb0w9YMAI5TzSqYZAkOMibZRZEMgoyYsh8S/pUiHtg7yytOMyjfKON+l7HtP3Ppwi5ADZKlg7zdubSFQ6LlCRCiyCZDNwsOcwpQkolAu0Whhzv2g1pDyw5gdp3uEQWn56xCBCWWKsA==
X-Forefront-Antispam-Report: CIP:164.130.1.59; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(36860700016)(1800799024)(23010399003)(82310400026)(11063799006)(4143699003)(261009223027099003)(3023799007)(22082099003)(18002099003)(261028144727099003)(10067099003)(261026140227099003)(261022105027099003)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Al0yAS+YDaLFSW39GI2JFm5yYLP7P21M7/L0UuqiMsbEi9leLwxu53wKwzA2jd0pvPTr0zMYy470o7v6jn9KpESLvOd5k6oTysioMwULBNnVC7UkO0IokSnZaJRfLRX8jUqahV5vCacNVck/w/NDk/RhFCS7T0sO1DCPtwF18dVgbKbLephUTYC+sbKyUxX5GmKHmwOLArbWVUIzEd0uUN6k9KhRrEeZQHdHrsuRErP6CjCr8G+0XpUD1vvCiWM1vWo8OPlYFvXGExCJE9mGagoenSxuOBUl7gHfzwf/qsaIFKYYjbDYS/jxvjPNbp3rFyQbnOu3gSUHaBxK4B8sWwXt7ddGiwBzaK0pv+Zh93M3v1r/bYFRiCJp65EQBrwT301xoPGXS++vXHXZIdJO9lcDAzlFe4i97b9fyKLvUnG17YoXyLhETvt5YaJTz48f
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 14:21:21.0382 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 9adf61b2-4544-4850-3fd4-08df5792076c
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.59];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: AMS1EPF0000008D.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMBPR10MB9903
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/11/26 14:58, Linus Walleij wrote:
> On Thu, Dec 10, 2026 at 1:18 PM Patrice CHOTARD
> <patrice.chotard@foss.st.com> wrote:
> 
>> I missed to indicate that patches 2 and 3 are temporary.
>> They will be reverted as soon as STM32 MCU's support will be removed from
>> Linux kernel (expected for v7.5 kernel [1]) and DT sync will be effective
>> on U-Boot's side.
> 
> What's the point with merging them at all at this point?

In the current STM32_U-boot_custodian/next branch in preparation, i included several
 pinctrl/gpio updates which are needed for STM32MP2 SoCs family:

468eab28f8d6e94b709eaf643647f2fad254f2c4 pinctrl: stm32: Support I/O synchronization parameters
a3f7b8b203b27929b7dae6ef9d3f8dd6dcea22a2 gpio: stm32_gpio: flag secured pin as protected
41c4882d6bfccb5eef868420f757c97baeaa8fd7 gpio: stm32_gpio: support RIF semaphore handling
564eafd8c7fb404c9f1efffcff3e84e2b97dfc03 gpio: stm32_gpio: release RIF semaphores before OS boot

But these update make STM32F769-Diso SPL code grow over the 0x9000 limit, so U-Boot CI build will failed.
I need CI build to be passed before submitting my pull request ( thanks to patch 2 and 3 of this series)

Kernel v7.5 is expected to be released around end of February with STM32 MCUs removal.
U-Boot DT will be sync with kernel DT v7.5 and then i will remove all STM32 MCUs support from U-Boot 
(STM32F769-Diso will be part of it) and expect to submit this removal for V2027.07.

> 
> They are big so unlikely to be added as fixes unless it is a very
> serious regression.

They are not fixes for v2027.01, they are expected to be merged in the 
STM32_U-boot_custodian/next branch for v2027.04.

Thanks
Patrice

> 
> Yours,
> Linus Walleij

