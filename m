Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FDB7606A32D
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 17:41:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=c2V7gZFZ;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=Mw3zrMj7
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 47EE380E96;
	Mon, 14 Dec 2026 17:40:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sySTaJRAe_uM; Mon, 14 Dec 2026 17:40:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 287EB80AD5
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797270057;
	b=dOQiO29EMULI5cPm/vseIJxgvUJPHVsxspLHygwpR1RobEmFC4DrciCV3UuzI0eTUexM
	 JBBX/hXUP5/vGg7+EqBgPjAi38XCnlhDiYSj72cPVE3Bf0I+Ml6YBBixhwtvilpQ3LN+1
	 LYecu0fRrK1pwy0HXce+HXy6UG41Fhksk2HSfclijeeGsU9bp5dxha8imedtsUJejLt9i
	 f8jK9YwX2wx1zZ6OcJNNTd0a4xdn2Crpf/dHTTBC9ciDFthbF7ZnN3a48j/KwcQ8rRzPJ
	 BMgS5Og6wtsW3U6plCDXGmtgmHpa9/yMVGbkn2Zhle8vO2bubos4prjLI2IOkatmG9w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797270057;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:X-MS-Exchange-Authentication-Results:
	 Received-SPF:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:References:Content-Language:From:In-Reply-To:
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
	bh=F7eQ7hcYudm/92IM143v8NBCCtoTLC8Ggwodhf8A0Qc=;
	b=tK48OA2BBxnL8AXf9ncRY1CfVZsEW7g+fwa/ve41oYlErd2jqnLhQE7Gl02pqyhcWfG+
	 0JKXsboSU8Y66KfN5y3nADd4ILdF3tSCL/7402YlaoLpm0QzbJClaTF5d6xqwB4T3VJAu
	 agtDtpysRO+MrnCx5+c6psi+RKaZ4+nVyVSSDQq3mPaA7NjA71/cLwI+0FhWmQKYNtPxI
	 mKHW9AICpvO+gxaAROKMSNPUa1TY0zzo6C5JPNdJT+tG8uxickZ6CIBoug5Y1xfKj7D61
	 BPNdk7nbh8arw+xOyXTlB2weeMS3BXXyCLqLR8FTrymRnPSbNa5TzHm7CgbJVE5/qpA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797270057;
	bh=F7eQ7hcYudm/92IM143v8NBCCtoTLC8Ggwodhf8A0Qc=;
	h=Date:Subject:To:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=c2V7gZFZGvTocCNk8n4FpN7drqnolu6adlMB/TXFz4u/tixPSI+KZYIkI8pDr7r8n
	 YyF32Asx/HKgUCrVGISDJHMkSc95RXryIx37kxzxJfp3/FUu+6WQQgHWJtowVdY/nK
	 4Uitigkvk7Q1zJKK3CK2b3xCntVXzz4bbVB4sFZUjN98JIqdWdeXLsZrj6SmVA3UTL
	 dMyGNpQqAn0D4GijFykpa3MAFPzTURCNEc5t122qyVgMO8aQhk74X5XYtovC0GLmJB
	 3OdVoUGYalxnWvR0jnQYENIx1b7SqZLN1agzvCu2WVgeIJW51op8YsALxC0kuVL3Bc
	 KNKhBV0CwpiLw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 287EB80AD5;
	Mon, 14 Dec 2026 17:40:57 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 71B1CD7
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 17:40:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 601C7405BA
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 17:40:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yq9Fd55bemlS for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 17:40:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 15302405BB
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c200::3"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::3;
 helo=du2pr03cu002.outbound.protection.outlook.com;
 envelope-from=patrick.delaunay@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=Mw3zrMj7
Received: from DU2PR03CU002.outbound.protection.outlook.com
 (mail-northeuropeazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::3])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 15302405BB
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 17:40:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=F7eQ7hcYudm/92IM143v8NBCCtoTLC8Ggwodhf8A0Qc=;
 b=Mw3zrMj7fzngzYzuv2uJRlI3g3poAcWX0L1HE5Qo9S9ox8MqiTYNOs13fAj+pynUXj2FMyEjXuavGz2ThKsvIVU8IV521w6VICj8Lct/Vc7smOycgb0uey7Iisb7S1nHVU3L1B+23A0HvRuPMiyknca6aDGpzuUujqgSeO5UCli+OZem7SjfFmrIvW5khPq+ur8FOrZsdQRnJ+NeycejWlzK6T9mFqJ8sUl/C2GOiAnnVYSuZkUKlMnR1iIz8eDfLvatokHsaxpYd1KczjvWfCQprKuVUEAnZ3ZYnDPs0g5OCbprfZYs5szI+TzmEfdgClwSxb+2adAZoXi2wkkvug==
Received: from DUZPR01CA0153.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4bd::6) by PAWSPRMB0016.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:102:35c::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.2; Mon, 14 Dec
 2026 17:40:48 +0000
Received: from DU2PEPF00028D07.eurprd03.prod.outlook.com
 (2603:10a6:10:4bd:cafe::9f) by DUZPR01CA0153.outlook.office365.com
 (2603:10a6:10:4bd::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 14 Dec 2026 17:40:47 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 DU2PEPF00028D07.mail.protection.outlook.com (10.167.242.167) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 17:40:47 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 14 Dec
 2026 18:42:08 +0100
Received: from [10.48.87.100] (10.48.87.100) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 14 Dec
 2026 18:40:45 +0100
Message-ID: <9ae17d3f-e081-4824-9fe8-efa2fcd7c20d@foss.st.com>
Date: Mon, 14 Dec 2026 18:40:44 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] clk: clk-uclass: check parent device UCLASS_CLK before
 retrieving clock pointer
To: <u-boot@lists.u-boot-project.org>
References: <20261201-upstream_clk_uclass_update-v1-1-328ea7b8ff21@foss.st.com>
Content-Language: en-US
From: Patrick DELAUNAY <patrick.delaunay@foss.st.com>
In-Reply-To: <20261201-upstream_clk_uclass_update-v1-1-328ea7b8ff21@foss.st.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DU2PEPF00028D07:EE_|PAWSPRMB0016:EE_
X-MS-Office365-Filtering-Correlation-Id: 4faabfdc-cfa8-45bf-0ab7-08df5a0962fb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|376014|1800799024|82310400026|18002099003|22082099003|10067099003|261022075727099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|6133799003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: Ia3NFT3vUJO97nwwOLZFWxXlvwMnJI42Kkbfpy8eJtY6dqRe1fEWktHmxC79aZ1fyuKaFeQeknzGZGBtXVwp2U6hHSK87Go7MqXYfoHMXAL2SzpnjZZIxTA4vC3noOLxKk+CKoV3X732eNQ13N8gBla4pK1nguwW9Md7qiBo0Fk276qHQqv2d3JpNvFWgsfS2OU30UhVmG1Pax8ZxJHHdb2WgKd0nobWq/PtNrlHN+p1euJK4rAxZQeknSzAPBtzNfnTTZlNiwrlvxGg0kAPUwb7Sr++5Mne/XVvzpfjP0BCTSMqw19BpZw2ozn2PSddBByrSG4Ip+YfA2He4LEh3AP5UcQQXCThAj/WzGJZZ0J8cmZL4VwLNH1T0t1VjsMSLU5I4qUdLe4ZOOlN6qOQGwBTkfXkFvWUOO2qa0VBTfeNiw1iJG8I8+oaOtYKfda6vdNSXZveJyIK7TF/Yk0/BWxqKbw0lrSx1ybOdEQ13fRW6vG+cE1vvL57Y4Fi5BabROLeOEFjMfhJoFESR9Zgs+O0LzHPBvF/qohi+ovzfToDDsuLPzYWQo0E2kO6yoO8Pz9lXOuqJNBp0drAXvuvAGK4BbVNtQKPfpePa3dS851r+B7lTUdem2PGaT3b+N1f8RkTvKAfVVDKjhYkQdgegbw2zPI0pcC4w7Z4OemWd6wMopngkkvbhxN4kBk07wyfhbtpRD8Y20QJVFHGxIJ0ow==
X-Forefront-Antispam-Report: CIP:164.130.1.59; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(376014)(1800799024)(82310400026)(18002099003)(22082099003)(10067099003)(261022075727099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(6133799003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: O8Xm3VBLG9t9r5e02DnE+r3zhfVxb2hNkJmtiz8ThjO1T1LJgikAsxa+1SzeJYXE2jFiys6NLj97O9H5tDaWWQtu8K47KMpGUjfRxBZtnKr4onvs3w/umK4M4yOTI9DEDai9glpesawVbSFHgQ0nV/FPdD/XuS50s2KscK/fjyWkTabJb72L+UqKct/wpf7ZcLTK0N2E+Itit1Q7GBCvmly4jELDTHrK0BgrPdYxBNLYv4J1i4yglIW8soBCGKje15tytveY+G4q9egTUP+5NT8xRurfkUeL85DundMhWDe+m6lJUkePKvAlvwiNJ7G4n7/YNYqb0wOPMOMnnS3YRdRg2tgI2JWdGhmej9fgQfStzTQoVwVMvtLDU2zbJpmUbgbfgBoF9mu6w4Q93f61cNikamD2c4kxSP25ig7SGk+lb0HCKERte7uImmAVIV8q
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 17:40:47.0533 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4faabfdc-cfa8-45bf-0ab7-08df5a0962fb
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.59];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: DU2PEPF00028D07.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAWSPRMB0016
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On 12/1/26 15:31, Patrice Chotard wrote:
> From: Gabriel FERNANDEZ <gabriel.fernandez@st.com>
> 
> Ensure the parent device is checked for UCLASS_CLK before retrieving its
> clock pointer.
> This fixes missing clocks in the clock dump caused by invalid parent
> devices.
> 
> Signed-off-by: Gabriel FERNANDEZ <gabriel.fernandez@st.com>
> Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>
> ---
>  drivers/clk/clk-uclass.c | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/drivers/clk/clk-uclass.c b/drivers/clk/clk-uclass.c
> index 0069ce9a887..9aafdc8b9e3 100644
> --- a/drivers/clk/clk-uclass.c
> +++ b/drivers/clk/clk-uclass.c
> @@ -517,6 +517,10 @@ struct clk *clk_get_parent(struct clk *clk)
>  	pdev = dev_get_parent(clk->dev);
>  	if (!pdev)
>  		return ERR_PTR(-ENODEV);
> +
> +	if (device_get_uclass_id(pdev) != UCLASS_CLK)
> +		return ERR_PTR(-ENODEV);
> +
>  	pclk = dev_get_clk_ptr(pdev);
>  	if (!pclk)
>  		return ERR_PTR(-ENODEV);
> 
> ---
> base-commit: 42680af8d15bb49201b298ab5f62058051c13083
> change-id: 20261201-upstream_clk_uclass_update-db05b92da8ee
> 
> Best regards,
> --  
> Patrice Chotard <patrice.chotard@foss.st.com>
> 



This patch add in clk_get_parent() a protection already present in function clk_disable() / clk_disable()

enable/disable parent is parent are clock uclass

=> if (device_get_uclass_id(clkp->dev->parent) == UCLASS_CLK)


So it is valid in clk_uclass to have parent which are not UCLASS_CLK and it is normal to check it.


Reviewed-by: Patrick Delaunay <patrick.delaunay@foss.st.com>

Thanks
Patrick




For information in STM32MP2, the clocks txbyteclk & ck_usb2phy_48m (not yet upstreamed) was not displayed by the command "clk dump".

This clk are registered with CCF but their parent device which are not in clock uclass (in the STM32MP2 exmaple it DSI or PHY devcie).

With this patch, the display is OK for this clock, for

in cmd/clk.c::show_clks(dev, -1, 0);

they are displayed  at first level(depth=-1) with parent = ENODEV 

in cmd/clk.c::show_clks(dev, -1, 0);

