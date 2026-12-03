Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0639F606A32C
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 06:17:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=qt25uO+3;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=PSeDaPSU;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=JEX8YC0o
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id CA65340AA2;
	Thu,  3 Dec 2026 06:17:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SH8IN-lrAIWf; Thu,  3 Dec 2026 06:17:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0660A40AA3
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796278674;
	b=VyYCFgc3ptpGW9Q+6Jqh2KZ55tVNdscYzhDhHmWcoLdqqDFesSzdwofoUroV4tItJ73Y
	 9ZjLlL5hoamTLUaAVUZfbinlA0nu+FI/yk3u5HdifQ1zKDw2ukpAvtoOrlciYBfkAiF/X
	 4tRtaFbxoJJfazirpU1KzNkSMqSaKRXGs70RggLsgqdhVlvk2GUkAvk3ucOHcLxE2bAqL
	 jCI4mDSo4sAowEZw5wHMHCWY1O44PgQC7NXA5+Aq4J5YJg3f1sLPsbTuJgnlxWyNU++Pk
	 p3aTphsy/RBt7ieoPExGQAvmyvVLnOCcvZm3rhDwZ0IvaEQsmPstHYmrSqqP0sOZjoQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796278674;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:Received:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-ID:From:To:CC:Subject:X-Mailer:References:
	 In-Reply-To:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=F5D3Mq6bzXiUh6bhKF9ANS+g/S0LN0JHTQBmJNSScRo=;
	b=DktWMb6xIPT8UTSa+Q0g4PPRw2r75ky0aNq5xHaW6QOlWkh9BOBr3hgnN+oME1SAKfd6
	 6cVlo9pbY45aIq08oMmfCAzixqf2vbxizdlFuGxSN6VxcUXVYB58yG9OaAcWCZjZ+/mIe
	 6+hbiPkh5dahPnK9iL1r+BvTWKzzzRYvHji/dOya3CRh2tjPIc/UCO1K0jV/I4S84HJEG
	 clfIg/Erq+PgnSRZ6DUJTd5iSbNObXahFTBTkC6WLtlt61hlakZX/G1XAwjhcFKzrr3tt
	 lhRJ8YYzhnIG7mFEJwtQ9AHgrqOG0FZ+5RavVK4ZdcCIM4flzeZ463TMHRCiY3KxelQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=PSeDaPSU;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=JEX8YC0o;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796278674;
	bh=F5D3Mq6bzXiUh6bhKF9ANS+g/S0LN0JHTQBmJNSScRo=;
	h=Date:From:To:CC:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=qt25uO+35vCwlAvW1hof6T/8kfZnaqJ4Zc5lOtBtSufyVp4RckH9i9NcAcCGtm+4k
	 DzCOZvMLpD21AfR2ZK3ulEapAqLnkBkW2eAy54MRa7mqjsHydOYjmC7d0TPtG9nr9w
	 RsDLTRNtFbTlTgnFu/k6HXufc3Xf9DA+1rENokRh4yB6asSgSTv6DYdC+8BmKzzacJ
	 NaRFe4ipbSOZfMOycsJDrNYI/X8rBwfPru7WEDhi6oE3XHCsZbVhCJbXnGgeIF++6j
	 EKF6qPKuum6bHnI5xYq8DCYGtXloyp8j63+zV5q/6dJqt2I3hpGHTpXvF8ekcYQzFT
	 AnpTID9htNkYQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0660A40AA3;
	Thu,  3 Dec 2026 06:17:54 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 5A1E7158
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 06:17:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 4010A40AA2
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 06:17:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OjLUpV0wwuez for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 06:17:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 71C0440A3A
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=148.163.150.75
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=148.163.150.75;
 helo=mx0a-0002e601.pphosted.com; envelope-from=anshuld@ti.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com
 header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=PSeDaPSU; 
 dkim=pass (1024-bit key,
 unprotected) header.d=ticloud.onmicrosoft.com
 header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256
 header.s=selector1-ticloud-onmicrosoft-com header.b=JEX8YC0o
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com
 [148.163.150.75])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 71C0440A3A
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 06:17:49 +0000 (UTC)
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
 by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6B335kQt090953;
 Thu, 3 Dec 2026 00:17:31 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint-05-2026; bh=F5D3Mq6bzXiUh6bhKF9ANS+g/S0LN0JHTQBmJNSSc
 Ro=; b=PSeDaPSUrRdwPDLiDoo4xoZTAkpn/dMNoCJYOOqTdcI0D/9hlK1kcfQSO
 r0OfOKZJNshkf02TDYLLkykmAGnf4Ot4vuVShqx1N1SqFl/hTXUKTU/xdvxUiCrs
 PKP3WFdB6NzqjDoiejRd/HIDjT/tOyfAapXBRS9MtCbpIrV78hmqPqGWak4/Y/v2
 NFCENKjnH29FC3fplqJtY2DKDJkFQNpVlPaIm6zp6NoLsM3b/BjaiZDxeC+WJ75q
 XprLg6D/YxRLZUUOFpMkmIfMWLPLWzkNFPIkfjTXHYLNjO8i5hRsnbaqF/70de2z
 YsGWGohyvbkQnBPsXkSb9jzmEHQrQ==
Received: from byapr05cu005.outbound.protection.outlook.com
 (mail-westusazon11010016.outbound.protection.outlook.com [52.101.85.16])
 by m0384305.ppops.net (PPS) with ESMTPS id 4jant747vc-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Thu, 03 Dec 2026 00:17:31 -0600 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=F5D3Mq6bzXiUh6bhKF9ANS+g/S0LN0JHTQBmJNSScRo=;
 b=JEX8YC0oFG1mJIwbFwIBCvG+pl53+Pgp1mychW4LSYRbAEiRFT976slDJpi7/FpvKr+nECtQEeJ/cMXDhAA4V8nhzwQ2e2xGlSUVSRyhZxBz0i7RLEaiNuALZtOMw8aqHcOzhh0VIkw/two7QykSfZbUzBOZioqe5pRyN/ekXlU=
Received: from MN0P223CA0030.NAMP223.PROD.OUTLOOK.COM (2603:10b6:208:52b::33)
 by SA2PR10MB4554.namprd10.prod.outlook.com (2603:10b6:806:111::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 06:17:26 +0000
Received: from BN7PEPF000000A3.namprd04.prod.outlook.com
 (2603:10b6:208:52b:cafe::21) by MN0P223CA0030.outlook.office365.com
 (2603:10b6:208:52b::33) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.11 via Frontend Transport; Thu, 3
 Dec 2026 06:17:25 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.195) smtp.mailfrom=ti.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.195; helo=flwvzet201.ext.ti.com; pr=C
Received: from flwvzet201.ext.ti.com (198.47.21.195) by
 BN7PEPF000000A3.mail.protection.outlook.com (10.167.248.155) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 3 Dec 2026 06:17:25 +0000
Received: from DFLE213.ent.ti.com (10.64.6.71) by flwvzet201.ext.ti.com
 (10.248.192.32) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 3 Dec
 2026 00:16:43 -0600
Received: from DFLE212.ent.ti.com (10.64.6.70) by DFLE213.ent.ti.com
 (10.64.6.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 3 Dec
 2026 00:16:43 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DFLE212.ent.ti.com
 (10.64.6.70) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Thu, 3 Dec 2026 00:16:43 -0600
Received: from localhost (dhcp-10-24-50-11.dhcp.ti.com [10.24.50.11])
 by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B36GgP62968472;
 Thu, 3 Dec 2026 00:16:42 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="UTF-8"
Date: Thu, 3 Dec 2026 11:46:17 +0530
Message-ID: <DNAVM2MAHSAP.23D7JSENBAIG3@ti.com>
From: Anshul Dalal <anshuld@ti.com>
To: Tom Rini <trini@konsulko.com>, Quentin Schulz <u-boot@0leil.net>,
 <anshuld@ti.com>
CC: Wadim Egorov <w.egorov@phytec.de>, <ilias.apalodimas@linaro.org>,
 <quentin.schulz@cherry.de>, <kever.yang@rock-chips.com>,
 <aristo.chen@canonical.com>, <alchark@flipper.net>,
 <u-boot@lists.u-boot-project.org>, <upstream@lists.phytec.de>
Subject: Re: [PATCH v3 2/3] arm: mach-k3: Set /chosen/bootsource for the
 next boot stage
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261117135124.207113-1-w.egorov@phytec.de>
 <20261117135124.207113-3-w.egorov@phytec.de>
 <855edbbc-31e9-4402-a3d3-12a7bf236ef7@0leil.net>
 <20261130231444.GT3176972@bill-the-cat>
In-Reply-To: <20261130231444.GT3176972@bill-the-cat>
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN7PEPF000000A3:EE_|SA2PR10MB4554:EE_
X-MS-Office365-Filtering-Correlation-Id: 3f81b8a0-86d7-4fac-a4a3-08df5105196c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|7416014|376014|82310400026|36860700016|23010399003|1800799024|4143699003|261009223027099003|18002099003|22082099003|56012099006|10067099003|261102123227099003|261022113327099003|261022105027099003|261022075727099003|261022115727099003|261028144727099003|261021121427099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: tEmPmUj9mXTuuNjMkWLVYRh8w7d39Kh2cgmB6/gpzIHSX80nsVLMu74Xv2nFZeUsXr83tAaFZvncRrsyhba+xta6tmVac7eb0RtI83KTuYDEHYs3EuRbPsqTn9PUr69+7nQYyxEsJnoaDI3lohF8/xgIzJKL023bFJs+z06AaaHHDVw7XSF8GtrJkrlPLi5Zx9/UOt3w3/H3qFghf41qQiyAWiR+w1j+lUWs5atBqiC3XOUCTz1J0FD7iYfN18TUJAOsY+D+pD+/NTKpuL8gIsEgQWa641ESbtCmwmbq2grzshM+/XSGXalEciaW3h3N9ccCD0eTkm+y6HAj7whlgHI/WN5b5KbIGQVqZA8C24biMI15nEEf4gJgvn0stw6VCtoC2eVrS7fqoUOjGg8mVXlWTRKvCDsRIYec0OyWgDyx8i1JXFR6oyRVmSodDGVmmgqmQwXo3Mq0T051lJZ01h10H0HU76TZp3u5+UetO6RXi84KXNt7Bq8Eu2mGlK8t6VRrBo2IsI92HoaCqn8jXa1d54+XmTeTd9f+9vdMN4W/CDqZjCAZy4VU791dzG9uOj5koLrxCIkI88swhxgaNVO8P3Y97IVtSOdpIkZntxTR6oA2xT6K95K6CtDcF6STAljq5PHZGRD1f+0AD6Lvpok82x8GS9TYJ6vWBkpEGx8tiqyPm9XADL3KRZ7KnvpEZSyhQaU4Jqgeopq0tWTFhA==
X-Forefront-Antispam-Report: CIP:198.47.21.195; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:flwvzet201.ext.ti.com; PTR:ErrorRetry; CAT:NONE;
 SFS:(13230040)(7416014)(376014)(82310400026)(36860700016)(23010399003)(1800799024)(4143699003)(261009223027099003)(18002099003)(22082099003)(56012099006)(10067099003)(261102123227099003)(261022113327099003)(261022105027099003)(261022075727099003)(261022115727099003)(261028144727099003)(261021121427099003)(261026140227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: WfES2/SIn7dezcvIslkGcGlwG8YqXDFqD98aF0B/+WYRUa9D+MbKei1FPE90DipVOJAOHbcbTrm+sin8jHI6hJpgQLecvolVtRWwNiRrTa5YroBhfX0DiYNXd1R6n1n3xFpT6y9PdW6bIGhVJdAcGbpTXNSG2p5ivoGGPpRj0yRlK2+/R+toOywMNT4KgeKphl400R2JPZDGkMnUxJMaHVKwDhfJlnvxNP1/0Xle5GEM3V3aW5+YAfsvnK6O4g09MOKBzx9bJAPZfH/ebtGZR6IFQ65lC/S0cg/sCOQk1qs14QgF9NUjuRkBn2c8r8FhlT7hcjRGSkzxAycAP2nzv1DZMhPvdH8U+tu3DbXIwlOo3J964uwmChrJ2p09KwB6rS9HVnuc/gbuzybtajmp0u9aUvnLkt9vJ3U1UNkyL9S36bXGk4uGgCvzGRynCxwl
X-Exchange-RoutingPolicyChecked: Ac0MDdFlhh7hM6rppddsA4yX9Jcc7qeZnJgDGU5d0/kvQHEP6AwEWL4bPUuZVYi+oSwMv85Su0zW/PE0OMkkcVlpuevRG+NVNB2zEtrnwSbx6SHpd4oZRRBMnTbujS/BWtPqzre0iZ/gwopCzGPxuwZSmJycrH1TkIkteA/tO82FBRv0oqPLvog9uKKnGbkr304GMlrx9iN3wZFpTf3sGA/Ld7v2E759oo7e6nWhW91VBW3EJULu9rPBSnXC2QUNUkVkv6XUSosSLbMWi/t8j1Mjn5EuHATpvWLAXPRBRkOXoi6q0pmyhm2aQ2n9d4x5I/9IOjsj+/YVn1iNRDeBSA==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 06:17:25.1882 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3f81b8a0-86d7-4fac-a4a3-08df5105196c
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7; Ip=[198.47.21.195];
 Helo=[flwvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: BN7PEPF000000A3.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA2PR10MB4554
X-Proofpoint-GUID: DDMbHi4tQ4WCauHoI2u2ggYQjzQlOSLC
X-Authority-Analysis: v=2.4 cv=YJIKWhGx c=1 sm=1 tr=0 ts=6b11097b cx=c_pps
 a=4V0jRqm32qvR0De7z9omKQ==:117 a=tJyPKKxUohctrY4NYmUjkA==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=taLDd7a_hP9WKsMzeGRc:22 a=sozttTNsAAAA:8 a=IE7uotysj9WLMmEmEukA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAyNCBTYWx0ZWRfX+9e5mNzfCML7
 lAw/5bLYQzZn+awqg9fxrL+BIsveCt5uCk4IaNUgxfPnXAeocWdQxjzo4HG47fThXk0kBpNjikx
 f5Ew8VfPBkkpHu4gM6fo971WfUmcBHc=
X-Proofpoint-ORIG-GUID: DDMbHi4tQ4WCauHoI2u2ggYQjzQlOSLC
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAyNCBTYWx0ZWRfXxFu1lo4q3WJc
 uLFn/2VftnpD6CZUK7Ipws2sjXDSsO4X/HjAxu2OP+VSCIduQe0R8/1g7yBrxSEf2b+gSqpADhu
 jSi+6SHnim3Wa33KOiMwgGPkGzT7MHwxlL+SJ6VOe57cRIpJsrTFACBD1sih5d5tt21cqn9pmSf
 0FQa5eNFRYjplqmc6JnPj7kvBlfAGhq66ZzrwdnTxDb+SorNuFHHUrd0rSqIR2MQzRTItWG8A1C
 dG+O2DfyJrKy5vMFn0yaaog46uLOO021BYuWf4pApAxbiO9MEL8g/d+zH7IFMHIgQw7wztKBu+U
 PrMLsxMJJ57LwLckv2gbWV3Xiuh+b9EzMGceC9t6LG7hvJLYSLmF/+NK/RprETKdOi12mp7eWex
 Pk1uLl5f4mv/ubQRncoEPIjvwTiCAckngJl9ft6PR0lN2Ee+D8FDM8J6gIGQZQVRb5IpXlPWb2e
 jJuhYxtzqnGvVhatDUA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_01,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 bulkscore=0 malwarescore=0 spamscore=0 suspectscore=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030024
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue Dec 1, 2026 at 4:44 AM IST, Tom Rini wrote:
> On Thu, Nov 26, 2026 at 07:43:48PM +0100, Quentin Schulz wrote:
>
>> Hi Tom,
>>=20
>> You seem to be the custodian for the two files changed here, can you ple=
ase
>> give this a review?
>>=20
>> I'm fine picking up patches 1 and 3 independently, and patch 2 lives its=
 own
>> life (possibly with more versions) or wait for your review for patch 2 a=
nd
>> take everything at once, up to you.
>>=20
>> Thanks!
>> Quentin
>>=20
>> On 11/17/26 2:51 PM, Wadim Egorov wrote:
>> > Call fdt_fixup_bootsource() from spl_perform_arch_fixups() so the next
>> > boot stage knows the device the ROM booted from.
>> >=20
>> > Implement bootsource_get_ofpath() for AM62x by mapping the boot device
>> > from get_boot_device() to its device tree node. For OSPI boot the path
>> > points to the flash chip and not the controller, since the flash node
>> > is what the OS maps to an MTD device. All AM62 boards name it flash@0.
>> >=20
>> > Signed-off-by: Wadim Egorov <w.egorov@phytec.de>
>> > ---
>> >   arch/arm/mach-k3/am62x/boot.c | 26 ++++++++++++++++++++++++++
>> >   arch/arm/mach-k3/common.c     |  1 +
>> >   2 files changed, 27 insertions(+)
>> >=20
>> > diff --git a/arch/arm/mach-k3/am62x/boot.c b/arch/arm/mach-k3/am62x/bo=
ot.c
>> > index a3a6cda6bdb..db07a550caf 100644
>> > --- a/arch/arm/mach-k3/am62x/boot.c
>> > +++ b/arch/arm/mach-k3/am62x/boot.c
>> > @@ -2,6 +2,7 @@
>> >   #include <asm/io.h>
>> >   #include <asm/arch/hardware.h>
>> >   #include <asm/arch/am62_spl.h>
>> > +#include <fdt_support.h>
>> >   static u32 __get_backup_bootmedia(u32 devstat)
>> >   {
>> > @@ -102,6 +103,31 @@ u32 get_boot_device(void)
>> >   	return bootmedia;
>> >   }
>> > +const char *bootsource_get_ofpath(void)
>> > +{
>> > +	switch (get_boot_device()) {
>> > +	case BOOT_DEVICE_MMC1:
>> > +		return "/bus@f0000/mmc@fa10000";
>> > +	case BOOT_DEVICE_MMC2:
>> > +		return "/bus@f0000/mmc@fa00000";
>> > +	case BOOT_DEVICE_SPI:
>> > +		/*
>> > +		 * The flash chip is described by the board device tree. All
>> > +		 * AM62 boards name it flash@0.
>> > +		 */
>> > +		return "/bus@f0000/bus@fc00000/spi@fc40000/flash@0";
>> > +	case BOOT_DEVICE_ETHERNET:
>> > +		return "/bus@f0000/ethernet@8000000/ethernet-ports/port@1";
>> > +	case BOOT_DEVICE_UART:
>> > +		return "/bus@f0000/serial@2800000";
>> > +	case BOOT_DEVICE_USB:
>> > +	case BOOT_DEVICE_DFU:
>> > +		return "/bus@f0000/dwc3-usb@f900000/usb@31000000";
>> > +	}
>> > +
>> > +	return NULL;
>> > +}
>> > +
>> >   const char *get_reset_reason(void)
>> >   {
>> >   	u32 reset_reason =3D readl(CTRLMMR_MCU_RST_SRC);
>> > diff --git a/arch/arm/mach-k3/common.c b/arch/arm/mach-k3/common.c
>> > index 6e382efdb3b..c7fd7b4f44c 100644
>> > --- a/arch/arm/mach-k3/common.c
>> > +++ b/arch/arm/mach-k3/common.c
>> > @@ -570,6 +570,7 @@ void spl_perform_arch_fixups(struct spl_image_info=
 *spl_image)
>> >   		return;
>> >   	fdt_fixup_reserved(fdt);
>> > +	fdt_fixup_bootsource(fdt);
>> >   	if (IS_ENABLED(CONFIG_SPL_OS_BOOT))
>> >   		k3_falcon_fdt_fixup(fdt);
>
> Seems reasonable to me, Anshul? And them I'll pick this up Quentin, I
> just wanted to be sure you were happy with it, given your previous
> feedback.

Hi Tom, the patch looks good to me.

Reviewed-by: Anshul Dalal <anshuld@ti.com>
