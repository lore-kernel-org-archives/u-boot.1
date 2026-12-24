Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB2B6606A31A
	for <u-boot@archiver.kernel.org>; Thu, 24 Dec 2026 12:35:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=FExn5hPK;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=cXD/FSVX;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=cXD/FSVX
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8D09260C24;
	Thu, 24 Dec 2026 12:35:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SB1iVlqJrB9N; Thu, 24 Dec 2026 12:35:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 8F22960B57
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798115722;
	b=nf4H+b/eD+Zauri2FfivrqUGYvXRatSfC1jX7SczHo/1QYrA2N9t1rIa0UOKyQYTH9Qu
	 CCvpJEejxG9PK5KpnuykvS4+2JOgiQNiIcZpbzXUkw0Jz8iv6R51yB3JbjjRXqKSO0rSr
	 AcwkyZaefb0MBsuJfviDdnrEiR/GRJqYguLOS03Fi1RfRRxXMgKHF1KpNeV6MWANpLP51
	 RwevgljZAhhXvqL88vbkLAZFUlTOwdRorMcKI9R5lzcLGlRfS1yXMOrKfd82fCfJtI9Tk
	 C8v9RWMm/twWgWV8hAcQ6eltfGqDOXVVEPAKuRBf1YIAEg8mv+T1JssMIAfgoc37lVg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798115722;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Comment:Received:Received:
	 Received:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:
	 DKIM-Signature:Authentication-Results-Original:Received:Received:
	 Message-ID:Date:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 client-request-id:request-id:X-MS-Office365-Filtering-Correlation-Id:
	 x-checkrecipientrouted:NoDisclaimer:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam-Untrusted:
	 X-Microsoft-Antispam-Message-Info-Original:
	 X-Forefront-Antispam-Report-Untrusted:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-EOPAttributedMessage:
	 X-MS-Exchange-Transport-CrossTenantHeadersStripped:
	 X-MS-PublicTrafficType:X-MS-Office365-Filtering-Correlation-Id-Prvs:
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-Virus-Scanned:
	 X-Virus-Status:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=amHa+XnHV0lc2qyQ4ADa9Zp+Y5XqnB1OrtaWeNObEM8=;
	b=IINerHdZ5sPor6OeNbRpmrqiXMoUeNm7VooL3XqG0JM+9H5ZJTUw+Fs0zP61Avqeo2O1
	 LWQmE+1FCDMzq9LL0yXvlWcJRNVkgCxw9JSClaollJfJhL63HVkQL9vmuubGQH1Y+E4Gn
	 h7fkyLhb4THi0cHg63AEQ5tG20PpIuVMhrZQRLe5g2QYHB0A+9vFonKVxWzafJo4p1NOG
	 +uAoDQUOlZyCcr631Hu/wTL5YhMiz6nGW6vNj03hTs9DeT3PKB5ro06OctZOXRgi9b/CW
	 tT7s+ZHSBfHX+8hMneSa3gQ6Zlh4HHGF+U78BWK3EEp2Eq/1jd3cemWAhFWjGbdLPBg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798115722;
	bh=amHa+XnHV0lc2qyQ4ADa9Zp+Y5XqnB1OrtaWeNObEM8=;
	h=Date:From:Subject:To:Cc:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=FExn5hPK+2P4J7cq09hGBfet7JqXyqtmfssDTcphsbypb9fMaslwCL7NNmXUl3Bqr
	 gFz2GSA6aHxuD7A4JwXEzOc2dDdxLSP2ybfyid0KQUvVrTLF+inFW5mIr2qes8ZIgu
	 Q9Vx/xxJOqrhBM6yquWphtabdnfV8lVYIzmWzmSoPR+iOSYx7I7cnP/IQyQ4HznHoe
	 6BQUS56bhxchoeiujGg7/2xK1ppFjxAw9fhxRr/HNEnRk8iqFvOfFADjhJCy3kk+C5
	 OdEKfi1Yt9encWNFyelKjHQEh1nMaFBEDW1sYyyN7PGKlVmK0arYeMVA4kzvnDNf+K
	 CNtmJor1FSnhw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8F22960B57;
	Thu, 24 Dec 2026 12:35:22 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 11C903A4
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 12:35:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 0D9DF40C60
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 12:35:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vU85sa823rgl for <u-boot@lists.u-boot-project.org>;
 Thu, 24 Dec 2026 12:35:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 8CBCD40C6C
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=2
 smtp.remote-ip="2a01:238:438b:c500:173d:9f52:ddab:ee01"
X-Comment: SPF check N/A for local connections -
 client-ip=2a01:238:438b:c500:173d:9f52:ddab:ee01; helo=phobos.denx.de;
 envelope-from=jerome.forissier@arm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com
 header.a=rsa-sha256 header.s=selector1 header.b=cXD/FSVX; 
 dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com
 header.a=rsa-sha256 header.s=selector1 header.b=cXD/FSVX
Received: from phobos.denx.de (phobos.denx.de
 [IPv6:2a01:238:438b:c500:173d:9f52:ddab:ee01])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 8CBCD40C6C
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 12:35:19 +0000 (UTC)
Received: by phobos.denx.de (Postfix, from userid 109)
 id 0F2B0847DD; Thu, 24 Dec 2026 13:35:17 +0100 (CET)
Received: from DU2PR03CU002.outbound.protection.outlook.com
 (mail-northeuropeazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::3])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits))
 (No client certificate requested)
 by phobos.denx.de (Postfix) with ESMTPS id B23E08056B
 for <u-boot@lists.denx.de>; Thu, 24 Dec 2026 13:35:04 +0100 (CET)
Authentication-Results: phobos.denx.de;
 dmarc=fail (p=none dis=none) header.from=arm.com
Authentication-Results: phobos.denx.de;
 spf=pass smtp.mailfrom=Jerome.Forissier@arm.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=amHa+XnHV0lc2qyQ4ADa9Zp+Y5XqnB1OrtaWeNObEM8=;
 b=cXD/FSVXNvHMtUinxxLT3NKwt5CK2elbikI53HVQZYWKcxa6mKv/lmpNf8+tBolEdrGKuAOsGIGLZ3JMnmW5BPH0GR+1glCoksb3zgJ45eBn89wgPKdIrYiP6o0m+OfLaW/8DAw6lSmakMyhXj2ZzbbbEGWHIE6/BLmqFE73iwI=
Received: from DU6P191CA0038.EURP191.PROD.OUTLOOK.COM (2603:10a6:10:53f::22)
 by GV1PR08MB10570.eurprd08.prod.outlook.com (2603:10a6:150:168::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Thu, 24 Dec
 2026 12:34:58 +0000
Received: from DU2PEPF00028D01.eurprd03.prod.outlook.com
 (2603:10a6:10:53f:cafe::56) by DU6P191CA0038.outlook.office365.com
 (2603:10a6:10:53f::22) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.12 via Frontend Transport; Thu,
 24 Dec 2026 12:34:58 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com;
 dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 DU2PEPF00028D01.mail.protection.outlook.com (10.167.242.185) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.13
 via Frontend Transport; Thu, 24 Dec 2026 12:34:57 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=amHa+XnHV0lc2qyQ4ADa9Zp+Y5XqnB1OrtaWeNObEM8=;
 b=cXD/FSVXNvHMtUinxxLT3NKwt5CK2elbikI53HVQZYWKcxa6mKv/lmpNf8+tBolEdrGKuAOsGIGLZ3JMnmW5BPH0GR+1glCoksb3zgJ45eBn89wgPKdIrYiP6o0m+OfLaW/8DAw6lSmakMyhXj2ZzbbbEGWHIE6/BLmqFE73iwI=
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
Received: from AM0PR08MB11733.eurprd08.prod.outlook.com
 (2603:10a6:20b:740::16) by AS2PR08MB9320.eurprd08.prod.outlook.com with HTTP
 via P2P; Thu, 24 Dec 2026 12:31:53 +0000
Received: from AM0PR08MB11733.eurprd08.prod.outlook.com
 ([fe80::29d7:e9ba:ff69:a0c3]) by AM0PR08MB11733.eurprd08.prod.outlook.com
 ([fe80::29d7:e9ba:ff69:a0c3%3]) with mapi id 15.21.0755.012; Thu, 24 Dec 2026
 12:31:53 +0000
Message-ID: <eeb5a41a-7605-4e2f-bcce-3d7d77bbb219@arm.com>
Date: Thu, 24 Dec 2026 13:31:52 +0100
User-Agent: Mozilla Thunderbird
From: Jerome Forissier <jerome.forissier@arm.com>
Subject: Re: [PATCH 1/2] phy: davicom: add DM9161B/C PHY ID
To: Du Huanpeng <sgdfkk@163.com>
Cc: u-boot@lists.denx.de, Tom Rini <trini@konsulko.com>,
 Du Huanpeng <u74147@gmail.com>, nd@arm.com
References: <20261211075346.1954770-1-sgdfkk@163.com>
Content-Language: en-US
In-Reply-To: <20261211075346.1954770-1-sgdfkk@163.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: PA7P264CA0157.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:102:36c::10) To AM0PR08MB11733.eurprd08.prod.outlook.com
 (2603:10a6:20b:740::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM0PR08MB11733:EE_|AS2PR08MB9320:EE_|DU2PEPF00028D01:EE_|GV1PR08MB10570:EE_
client-request-id: 4887b9a0-c184-4bfb-a191-e5752e60a6c9
request-id: c84fe04e-66b0-4583-130e-08df61b9e416
X-MS-Office365-Filtering-Correlation-Id: 9bb43f11-91ae-4e46-3cff-08df61ba51c7
x-checkrecipientrouted: true
NoDisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted: BCL:0;
 ARA:13230040|23010399003|366016|261223233116899003|1800799024|376014|10067099003|261022105027099003|261026140227099003|261028144727099003|261021121427099003|261022075727099003|261021123027099003|261102123227099003|261009223027099003|11063799006|56012099006|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info-Original: NtUYBsyOB831UtebXhfE2erdAntZMI+i1yOdn6cA3tgexwQYKCDUQDWl0865Ly3tYVQhoh+ZxAkCE88iN3BG9s8dfvZUX3pGBUe3Lnv79tgeLuhPeFmd1HtAPo8gUqipBoTG0CZcpOIrT4FZV0N4tkZQ8LLOBdd1cCbrrAR9+EPqNOQIMmVwC7OhVrm9wO9rXSkIpkAeLRRsLFfNqfJQdhYuJ5xyH3GjgZGo0r0njwrNJiLvxhnpl6/fgujPLe6qiuvQghujBGcXR+4NdWVN/p8rI+yz9G2UGgJ9GKYFnS/nEx6pq4AY6NXkL98MW/3NflczpqYP+3gaf3eH36WeR8qw4qx+DfddCSz6ls+//OHwONuD05zts4rPwy19xW74dsQJcp3Pj6hd9dxrRg5+Cy/cGEIRrKqboIM5ddL/7GJMGhWR/tQNsV/Vt9FyT6E650pwaatv18ZBJ+gMPDDMY6CMFgQQY8MJsnasH+9QCwxOSaWj7nof0AOV/56P4QwaHnZjP1OAUKiXnd67E72eN/2s4ICDTYJfIdQfGBd83IBAijBmaNiZuwlvyE08HXgCVtYVhKK7B6ueKLt5VMpZRQ6jlFeFP4kAeKor1Ntgs5Ahp4VfFL5WlyUEvfTYTKHT
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255; CTRY:; LANG:en;
 SCL:1; SRV:; IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(261223233116899003)(1800799024)(376014)(10067099003)(261022105027099003)(261026140227099003)(261028144727099003)(261021121427099003)(261022075727099003)(261021123027099003)(261102123227099003)(261009223027099003)(11063799006)(56012099006)(22082099003)(18002099003);
 DIR:OUT; SFP:1101; 
X-Exchange-RoutingPolicyChecked: EPd78xXeS1Z6H7AqhJnfVcym2o2QOTEJRKXWelHgUnfN/BvgdoR+1tO0fkXp98SHMmPohGAcLs/KhGRz+wwaldXPLrZjNQxLlBDhC0hz6bBM4fA5cF/N7zuDpmpYTLSELkNfHT6isqbKmm3LPe+3RYVuAe6QAtEyET4E65FvwXE087TIiPY2aAJLSZmyePPQ0UtDLoTe2c+BtTRz0sMmjW868eJ+UYIJ1jRPdO68sOqnukKjZ6XkEJPRgs9yrtqgccx6Lvd7CifWHQmzHtAWtwubhvnCbpGw5beabP7SotM9Y/kGGqz9ItY47lAciae7MP/VlGfsOkZX36/sYGiUtA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS2PR08MB9320
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: DU2PEPF00028D01.eurprd03.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: c84fe04e-66b0-4583-130e-08df61b9e416
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|376014|35042699022|1800799024|14060799003|261223233116899003|82310400026|22082099003|18002099003|261009223027099003|10067099003|261021121427099003|261022105027099003|261102123227099003|261021123027099003|261026140227099003|261028144727099003|261022075727099003|11063799006|56012099006|13003099007;
X-Microsoft-Antispam-Message-Info: VGMpGBlbJdsOhay2ywrEn+HBSGiLJS+9G9FnYNnoWyclQfQM5r5gjrsl3Sl/yFECRttnmwdk86LrfYbpiPcKIVxR4+v2fOTpw2DxQN8frPmfW3hrRjRG0tGCRuY06eO+cRKj7E/ElqeEf8bE3GXVWHiHXoXb3TQulLy3/4f8H2YIcqfDep4YvxSneo89FpCIaoK8R4yvbqldq8F5WD8qOggsf0DvTEoApGTtHt3nAX0njPxqrsaH2M9T6ahT5V0GO5mZD5libTx7a9O4RS23jaIWQRBFrSRP4V4ig+vAb8W9sCoTwi7ko1DUV+YuyOdTw9I5SkHDHVEpUiOqdv/Qj36vzsfvRcEm9+qV+uiRPh/K6cZG9t8z5EJSeKraEDZzCLOAL2TM3dsyLmsHCT+HsKYYeiOg8wy2kxDEbYmS7e7rCoCTTAcp1nR+u83wbmrwTkeCus04TXAY/dT2/A2bGC717DdAJpAdiFi0i5G5nPd3MyZf9PpKgLExz1A8p7yIzF9AXjPVqzumutE5HjwnyeXt03TfVOwvlh0WOP0mi+NiHkNZPXG9cmCJVLmuabJjMC9GpuK/R02EOvzkuWovCRp6zpbz/lJfJ4P4JE5xSL9JCMWa2C0ZYt1v9tWSiGG/pTC5vPe97RLbAPsh9FeVIw==
X-Forefront-Antispam-Report: CIP:4.158.2.129; CTRY:GB; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:outbound-uk1.az.dlp.m.darktrace.com;
 PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(376014)(35042699022)(1800799024)(14060799003)(261223233116899003)(82310400026)(22082099003)(18002099003)(261009223027099003)(10067099003)(261021121427099003)(261022105027099003)(261102123227099003)(261021123027099003)(261026140227099003)(261028144727099003)(261022075727099003)(11063799006)(56012099006)(13003099007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: l+BdhJKxi4OhzUPYXs9Abm1yAsCbWhTtUvvTq45Rkq/UYGZSvarndEHNzTqzq27pdGPnzU9PQs9PJviLhsmKlWviIGWRthluBqSh47TzDZOx38uDgIs5u/2yW7gb403g8B5PMBXmdDTArkJbRugmPU3FJcVyOwKhgXwaRAZaCe5D6ZggZOoqyWF7zcrRNjUmyFNqTDBXGFrpCnC/7KDFGFtzUXum3agQFsh5iipJ0biT8+PyMiUJi3J/zT+LtRWjBqh3WTw20P/InUJQHGWsFuwtQ9OEShZtAYWsS6stfw1d8Qn5HekGEndt8ybECNLJ3I3zx57egN/LB5xm9Yyn0DWbNwjgNAYMdmdgmzIbF6YFdqqL5C2vb0+bxoKB7tAURlpXbMh2bpdBGEt+7p2/ydLZ/GSHss7U9NfgGHHKy7hVBtuqdEJoxaVO80IZ5AGR
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 12:34:57.2751 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 9bb43f11-91ae-4e46-3cff-08df61ba51c7
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d; Ip=[4.158.2.129];
 Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource: DU2PEPF00028D01.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1PR08MB10570
X-Virus-Scanned: clamav-milter 0.103.8 at phobos.denx.de
X-Virus-Status: Clean
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-22.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> From: Du Huanpeng <u74147@gmail.com>
>
> Add PHY ID for Davicom DM9161B/C (0x0181b8b0, mask 0xffffff0), which
> was added in Linux commit 1059261e7d6a ("net: phy: davicom: add IDs for
> DM9161B and C variants"), in preparation for Loongson LS1C300B
> Smartloong-1C board support.
>
> As that Linux commit notes, DM9161B/C use the same model ID as DM9161A
> (only the revision LSB differs, which is masked out) and are for
> practical purposes the same.
>
> Tested on Smartloong-1C (LS1C300B, DM9161C, RMII mode, 10 Mbps).
> Link: https://git.kernel.org/torvalds/c/1059261e7d6a
>
> Signed-off-by: Du Huanpeng <u74147@gmail.com>
> ---
>  drivers/net/phy/davicom.c | 11 +++++++++++
>  1 file changed, 11 insertions(+)

Applied to u-boot-net branch for-next [1], thanks!

[1] https://git.u-boot-project.org/u-boot/custodians/u-boot-net/-/commits/for-next

[1/2] phy: davicom: add DM9161B/C PHY ID
      commit: f5648a20f00fb53084a90808aa048949846fc29c

Best regards,
-- 
Jerome Forissier <jerome.forissier@arm.com>
