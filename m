Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 050D9606A31F
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 15:29:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=SvnU6/1Q;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=Ldih9KjZ;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=Ldih9KjZ
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A5B8560720;
	Tue, 29 Dec 2026 15:29:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cFxaOzCjFGvY; Tue, 29 Dec 2026 15:29:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org E9AAB606A2
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798558192;
	b=V6cC3kN7ikYv1uNxfjKL9tbsUv1nvXkGVXOyzam/hLMLqE+1mzZjHa8DuuM3OtBGB87p
	 tF4gsFlXTTxr/QrUHPdqK+4Z43fieTGyhQ3Ae81Khdg0aiTNTZGHUA7i1PCUIZsAyNQef
	 9jOodVjyb1UTydVFLySBd7axiUY7mXK4kNAOOB+MSghj29EErblrp7Vm/WbkNiX5kXy2P
	 sfa2reD+yshmMTnvB5aodG0be+ZGSbpcnSfIIBtDX20ZZDmd0we5V3ywgV14YIIBevrPp
	 vITW4ThjWReqBGLEioTKSIfulbwGxSVOxixW0MNBZFgMy7nxdD05p0Q8XmDEcyfiCeg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798558192;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:X-MS-Exchange-Authentication-Results:
	 Received-SPF:Received:DKIM-Signature:Authentication-Results-Original:
	 Received:Received:Message-ID:Date:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:x-checkrecipientrouted:
	 NoDisclaimer:X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam-Untrusted:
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=JYVPOSpSacVOJMhYSC/TMNvuCvPKW0IleKWnbDqXh5s=;
	b=WPsr6FuBalN3rVutywtF9xtCQvBLUjXrImlxmvITY761aJRiHzPrdqwirO0hRVBtJuIz
	 vPuHlqK92uQVkBEo1mI92Y1eMiEtMV4nFKd0JxX9NXIoBkYjC366um+fptp6HL3E4v2fR
	 VklfsxwgT5EsO2bWED23U8izkWbCELAIj50goKDTRSwJc8Vq6MDgPI+dgRXesVbmw9Dtf
	 W4YnurG0K9EBRVv3ZP7VbPy3XQ58ir6su4dkqRf2xEMnnE0pwsDlUYUp9g1TCmJVA4Dg1
	 DGj/Yb4HmedhsaZC59xEbKtV36r5PnGidB/mzbEuWDwQpFJjtmS4RoXBgTrHFWQMl+Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798558192;
	bh=JYVPOSpSacVOJMhYSC/TMNvuCvPKW0IleKWnbDqXh5s=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=SvnU6/1QBxOlgy8wQ+umIFqESO75wQONsD2yW+ImP//fxwESY91wRPbV2X00xaFDp
	 424lIs2Rwx5t5xFpa4SbRxUZ20df6EGXFR+8UTNP++YxpmZL5I2hnRXK8ji+xLaFq9
	 JPXj0HfKZyg1TftYmCxg9sjmsJQg0TpJqwyaUdZoxuFuXWLy6W2TNjdntuRfJGLdBe
	 uH/hrTXRLbHFxdru0yz40XXJedmgXO4JAwtiZy6O81jVTnYcNqUTkqpCiailnuqS+r
	 0J0BGVocvVCLwZ5mOOjzLzu/EPJgZWjhYU1fNTpcL0wQxWiU8Dpmqp4yiggmTVtcnN
	 P7wq4s+HGgeQw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id E9AAB606A2;
	Tue, 29 Dec 2026 15:29:51 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 368CC296
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 14:37:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 1C2E04008F
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 14:37:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id e8V56RClxbEU for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 14:37:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 04C3D4006F
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=2
 smtp.remote-ip="2a01:111:f403:c200::5"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::5;
 helo=duzpr83cu001.outbound.protection.outlook.com;
 envelope-from=harsimransingh.tungal@arm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com
 header.a=rsa-sha256 header.s=selector1 header.b=Ldih9KjZ; 
 dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com
 header.a=rsa-sha256 header.s=selector1 header.b=Ldih9KjZ
Received: from DUZPR83CU001.outbound.protection.outlook.com
 (mail-northeuropeazlp170120005.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::5])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 04C3D4006F
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 14:37:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JYVPOSpSacVOJMhYSC/TMNvuCvPKW0IleKWnbDqXh5s=;
 b=Ldih9KjZ3vy3wNJi+M9ipU1MyLNbPQrkeaJj6ud4sO3L5X1AlUfLCBYQga0wnNbTQXTOTk2Iwta+bAAJWrxc6zflYDHhf7jb37cjNYtUzRpI1nKkzlPrBCacQcyee1Wgt3c5Yg0JIaGs7SkMjOBCh6DBzr6aXzFwqTpwcu80o6o=
Received: from AS4P195CA0016.EURP195.PROD.OUTLOOK.COM (2603:10a6:20b:5d6::18)
 by DU2PR08MB10186.eurprd08.prod.outlook.com (2603:10a6:10:46c::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Tue, 29 Dec
 2026 14:37:21 +0000
Received: from AM1PEPF000C1AD6.eurprd02.prod.outlook.com
 (2603:10a6:20b:5d6:cafe::c) by AS4P195CA0016.outlook.office365.com
 (2603:10a6:20b:5d6::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.7 via Frontend Transport; Tue, 29
 Dec 2026 14:37:21 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com;
 dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 AM1PEPF000C1AD6.mail.protection.outlook.com (10.167.242.101) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.7
 via Frontend Transport; Tue, 29 Dec 2026 14:37:20 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JYVPOSpSacVOJMhYSC/TMNvuCvPKW0IleKWnbDqXh5s=;
 b=Ldih9KjZ3vy3wNJi+M9ipU1MyLNbPQrkeaJj6ud4sO3L5X1AlUfLCBYQga0wnNbTQXTOTk2Iwta+bAAJWrxc6zflYDHhf7jb37cjNYtUzRpI1nKkzlPrBCacQcyee1Wgt3c5Yg0JIaGs7SkMjOBCh6DBzr6aXzFwqTpwcu80o6o=
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
Received: from AS8PR08MB9792.eurprd08.prod.outlook.com (2603:10a6:20b:613::5)
 by AS8PR08MB6150.eurprd08.prod.outlook.com with HTTP via P2P;
 Tue, 29 Dec 2026 14:36:48 +0000
Received: from AS8PR08MB9792.eurprd08.prod.outlook.com
 ([fe80::dcb0:37c8:d77c:438c]) by AS8PR08MB9792.eurprd08.prod.outlook.com
 ([fe80::dcb0:37c8:d77c:438c%4]) with mapi id 15.21.0779.004; Tue, 29 Dec 2026
 14:36:47 +0000
Message-ID: <236bd944-a168-41fa-a40c-69d49a89d5ba@arm.com>
Date: Tue, 29 Dec 2026 14:36:46 +0000
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 17/22] efi_loader: enable TEE runtime
 QueryVariableInfo() over FF-A
To: Ilias Apalodimas <ilias.apalodimas@linaro.org>
Cc: u-boot@lists.u-boot-project.org,
 Abdellatif El Khlifi <abdellatif.elkhlifi@arm.com>,
 Tom Rini <trini@konsulko.com>, Heinrich Schuchardt <xypron.glpk@gmx.de>,
 Simon Glass <sjg@chromium.org>
References: <cover.1794221712.git.harsimransingh.tungal@arm.com>
 <e2d5fca8121bf452af978a2cef749b5add724d42.1794221712.git.harsimransingh.tungal@arm.com>
 <CAC_iWjJqjM1xs7BOh1c=HmKtojpGTJhJLxUEuSTF8KZRfb_H3w@mail.gmail.com>
Content-Language: en-GB
From: Harsimran Singh Tungal <harsimransingh.tungal@arm.com>
In-Reply-To: <CAC_iWjJqjM1xs7BOh1c=HmKtojpGTJhJLxUEuSTF8KZRfb_H3w@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: PR1P264CA0062.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:102:2ca::17) To AS8PR08MB9792.eurprd08.prod.outlook.com
 (2603:10a6:20b:613::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AS8PR08MB9792:EE_|AS8PR08MB6150:EE_|AM1PEPF000C1AD6:EE_|DU2PR08MB10186:EE_
client-request-id: 1689b48f-992e-40e0-9693-d7ee216dc23b
request-id: 91a4a27b-d354-41f8-852b-08df65b92ae7
X-MS-Office365-Filtering-Correlation-Id: ea4f24db-a056-4428-29c4-08df65b93eb0
x-checkrecipientrouted: true
NoDisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted: BCL:0;
 ARA:13230040|261223233116899003|376014|23010399003|366016|1800799024|22082099003|18002099003|10067099003|261026140227099003|261021121427099003|261021135927099003|261021123027099003|261026121527099003|261009223027099003|261022105027099003|261102123227099003|261028144727099003|6133799003|4143699003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info-Original: EWIy2k7t+9J57+Kn6f+Tq6V2M3eTbwfMFeWR5/SfsEW7Jdh1ZAVzuPPthiIYIFYDnKC2tOqexUhCHUWf1XrqBQ+0JHYQWkN/9TbzLb2C6771Ilk19y0T6T+DxHFzxHHIWK1qm9oV7VEX46c049Pf0rVkpiLYB2E+szkwdzxtfueZcbtPBQCvtSF9ii9xHCfCW7S2fXUMHQ6e2N96FTemwFVE4goMxp6NfczSwMBvSP+6hEPjgt6BG/PDEZ8z14OSxasaIzOGD8+XTpKU17wQharSiq9kK41LyTds9676WgQ4FlGuTYmF3xydHPDlyrr+Nji3fkgG24PEolgatsKzhWXVnAb5lMIVsH5vvdhipEpBHetRiRJ7aDj9f4Sqsngs68EybHawTX8uhh8AUe+c/tnqAUgJEUW5HM1dk7X5BLnq5LsG7vonSZSstW1ZSTEVrUwL2AD7gfqAtS5UPxBA9Kq2EUrtgfYFV+wAMKZQXRaMRgqSayGwifpGEhHAzJZct9AMfnDuJQWum0Duoy9vSOVn8VZWR2wsBUfY8UB6mW2cbley4oOFZdXd8xkvRcQMX7MOO1mG6VXIPTHzoA7FrpMgAuD3uC1pGfcpZIr8uJ5ByTxkocj90sv/EKsUPLDzV2XNbi+vT3Giqihk3lAXzQd92P6t6m9Rh29OgnPn9hk=
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255; CTRY:; LANG:en;
 SCL:1; SRV:; IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(376014)(23010399003)(366016)(1800799024)(22082099003)(18002099003)(10067099003)(261026140227099003)(261021121427099003)(261021135927099003)(261021123027099003)(261026121527099003)(261009223027099003)(261022105027099003)(261102123227099003)(261028144727099003)(6133799003)(4143699003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-Exchange-RoutingPolicyChecked: Brvi5BVNWSKkXrqHbLteX0j0y8WrR63LbfKigbKt+C+SriTaXqO0yXR/ZwTuRs1MilxoKVrMaG22kmF4OdQCGn4QV46Tjv9knDwZGzm0BAbj7USM6lGoHHZAW4798qnJwelH55LxAbBV48/mEBh8koWbDwjLmSJIrzABhG4L0eqUJWNylD8zS0CGPOL8AL7rx9tsw2wH+bfXMUbTLSr6BObIt1rS/P2z7i0XMbsp1a26R2xp3+PblKLD5Oy/S1KAY6ceWjmZYj2FzARL+jx2xUnO6NLL8YpgDHlxPreJsUWLSFZKTAgkBy1Ovcz2o0fhwjGLVnLNIPfcTFz3Y6GGmw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR08MB6150
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: AM1PEPF000C1AD6.eurprd02.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: 91a4a27b-d354-41f8-852b-08df65b92ae7
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|35042699022|261223233116899003|36860700016|14060799003|23010399003|1800799024|4143699003|11063799006|56012099006|6133799003|18002099003|22082099003|261021123027099003|261021121427099003|261021135927099003|261102123227099003|261028144727099003|261022105027099003|261026121527099003|261026140227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: jejBVYJaUyfkyPLQX1oYyhJh5gMnZ0qpOUgfMGztlDVJU+tv8IdpjlAhi0naDfWwL/tzetErUr3E0b54JySAaZfWQlLZmzwHPLrvI7cCym9XqA8l+HhufEja/LhcPSnFNy4/Cnub4LdQjJGGYT68ooKsZLOH8w9oSmE82y+hJDic0DJEh8rv5TErbyRv8LFbnaABAD/u/22yUZaVCMKKbc182UG60/PB/9yeNVBMkRj7vKGoBydS/d5JNJ/tdR/XHZZ4t0avmg1ChPFAXwQY+5UmTSmc/wAFhnvc90Ul2Wl0rJkk9KDBcfpe6gF5nbWUutaeMfJEHPI2kntOOaxCQ34oPn491FrQllVSFIwoGwxVnw8QvczRn/bjTNOVL4gw7iFLoEQlnpDTvw9SGDOBX5rP3whb35gWOpxtvJfbu68qoVOWxtX7EWN2wVjXiVrpayHAD+0wJDJPDN53T+Udrahv5o3ij4L4E3v9ZszKfU5S6edM7uX6q01k0j5U37seWGusH8nX7puLfEDKiOFpbnbZX3eNF6EDgugGlBNjDauuKmYDoSCTAqujROhCO+vLM/gaVPAb3o6TQ72skUOoJpTc+iaaGz1URiB0iPHrlvKJWQ5U552oae+3QkPDb+vTr6hRP/bmQRHMb/cauagwcX0nobc6wZakE/QeHEQLMcmxy0/ffp04KvgxoVbPBXus6tD4dIpWGqL43JokaqJNuA==
X-Forefront-Antispam-Report: CIP:4.158.2.129; CTRY:GB; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:outbound-uk1.az.dlp.m.darktrace.com;
 PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(35042699022)(261223233116899003)(36860700016)(14060799003)(23010399003)(1800799024)(4143699003)(11063799006)(56012099006)(6133799003)(18002099003)(22082099003)(261021123027099003)(261021121427099003)(261021135927099003)(261102123227099003)(261028144727099003)(261022105027099003)(261026121527099003)(261026140227099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 8Pen9eAYJzBiWOsrDGYpKyfDwZt7WBDBDhI+hjkoyy+14LHQAD4xiIafXPA+qYDwASmxo1tKqsY15IFhRt92uq47re647CxVmORVyiXg4Dt2/REvXHrl19UWtjXvqC/GEOoTRl2bhVE52pvwBo6yTAGHC+x089XdirEgYKqC4+1pX4j66vi4DC4lOkr3lJJ/PjhMJHKw6s2fQYcBbqGke0pzobcUihRk1OCfVMiE3GsRy9ZRRb37FgoGWDOf149HQLj0XFUK+hUr1wMcmRV8rErBmmW8oPzGDUE4yGKIcRh4gEvVWE+iR7OugUnjb7TcxWWMaFAgWsR5UiNUdHBfhuCrycZsRp7IL80C5iVFHxge+VNUQSh8whhkF2ZFPNxWRLR3p5ZjDuD1xZnZKaPJAVDfZZ0QiRIbKAyHSEQTopr8jQsOMhM/GCYR5k+bT//f
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 14:37:20.3937 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ea4f24db-a056-4428-29c4-08df65b93eb0
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d; Ip=[4.158.2.129];
 Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource: AM1PEPF000C1AD6.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU2PR08MB10186
X-Mailman-Approved-At: Tue, 29 Dec 2026 15:29:50 +0000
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



On 17/11/2026 07:35, Ilias Apalodimas wrote:
> On Tue, 10 Nov 2026 at 11:58, Harsimran Singh Tungal
> <harsimransingh.tungal@arm.com> wrote:
>>
>> Add the TEE-backed runtime QueryVariableInfo() implementation for the
>> FF-A/MM variable backend. The runtime path uses the shared MM
>> communication path after ExitBootServices() and returns the variable
>> storage limits reported by the MM secure partition.
>>
>> Reviewed-by: Simon Glass <sjg@chromium.org>
>> Signed-off-by: Harsimran Singh Tungal <harsimransingh.tungal@arm.com>
>>
>> ---
>> Changelog:
>> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>>
>> v6:
>>
>> Ilias:
>>
>> - Restore OP-TEE runtime callbacks when FF-A runtime mode is disabled
>> - Rename FF-A QueryVariableInfo runtime handler with _ffa_runtime suffix
>>
>> v4:
>>
>> Ilias:
>>
>> - Split the runtime QueryVariableInfo() support out of the combined
>>   runtime variable-services patch.
>>
>> v3:
>>
>> Ilias:
>>
>> - Rename TEE/FF-A runtime handlers to private *_int_runtime names
>> ---
>
> In order to call set variable at runtime EFI_RT_SUPPORTED_SET_VARIABLE
> has to be enabled. Linux will mount efivarsfs as RO if that's not set
> in the config table. How was this tested for runtime support?
>
> Thanks
> /Ilias

Hi Ilias,

I checked this on Corstone-1000 with the customised driver implemented
on linux to test FF-A runtime operations.

The driver calls the EFI runtime services directly from the kernel. It
uses the kernel EFI runtime service pointers to call
QueryVariableInfo(), SetVariable(), GetVariable(), and
GetNextVariableName(), then validates the returned status and variable
data. With that path, all operations pass.

However, efivarfs is mounted read-only:

  efivarfs on /sys/firmware/efi/efivars type efivarfs (ro,relatime)

So the FF-A runtime callbacks are working, but Linux userspace access is
blocked because U-Boot does not advertise SetVariable support in the EFI
Runtime Properties Table.

I will update the series to modify config table accordingly for the
FF-A runtime path.

Thanks
Harsimran Singh

>>  lib/efi_loader/efi_variable_tee.c | 64 +++++++++++++++++++++++++++++--
>>  1 file changed, 60 insertions(+), 4 deletions(-)
>>
>> diff --git a/lib/efi_loader/efi_variable_tee.c b/lib/efi_loader/efi_vari=
able_tee.c
>> index 9bcdef5887f..5a887348c39 100644
>> --- a/lib/efi_loader/efi_variable_tee.c
>> +++ b/lib/efi_loader/efi_variable_tee.c
>> @@ -1201,6 +1201,59 @@ out:
>>         return ret;
>>  }
>>
>> +/**
>> + * efi_query_variable_info_ffa_runtime() - get information about EFI va=
riables
>> + *
>> + * This function implements the QueryVariableInfo() runtime service for
>> + * OP-TEE with FF-A runtime transport.
>> + *
>> + * See the Unified Extensible Firmware Interface (UEFI) specification f=
or
>> + * details.
>> + *
>> + * @attributes:                                bitmask to select variab=
les to be
>> + *                                     queried
>> + * @max_variable_storage_size:         maximum size of storage area for=
 the
>> + *                                     selected variable types
>> + * @remain_variable_storage_size:      remaining size of storage are fo=
r the
>> + *                                     selected variable types
>> + * @max_variable_size:                 maximum size of a variable of th=
e
>> + *                                     selected type
>> + * Return:                             status code
>> + */
>> +efi_status_t EFIAPI __efi_runtime
>> +efi_query_variable_info_ffa_runtime(u32 attributes, u64 *max_variable_s=
torage_size,
>> +                                   u64 *remain_variable_storage_size,
>> +                                   u64 *max_variable_size)
>> +{
>> +       struct smm_variable_query_info *mm_query_info;
>> +       efi_uintn_t payload_size;
>> +       efi_status_t ret;
>> +       u8 *comm_buf;
>> +
>> +       if (!max_variable_storage_size ||
>> +           !remain_variable_storage_size ||
>> +           !max_variable_size || !attributes)
>> +               return EFI_INVALID_PARAMETER;
>> +
>> +       payload_size =3D sizeof(*mm_query_info);
>> +       comm_buf =3D setup_mm_hdr((void **)&mm_query_info, payload_size,
>> +                               SMM_VARIABLE_FUNCTION_QUERY_VARIABLE_INF=
O,
>> +                               &ret);
>> +       if (!comm_buf)
>> +               return ret;
>> +
>> +       mm_query_info->attr =3D attributes;
>> +       ret =3D mm_communicate(comm_buf, payload_size);
>> +       if (ret !=3D EFI_SUCCESS)
>> +               return ret;
>> +       *max_variable_storage_size =3D mm_query_info->max_variable_stora=
ge;
>> +       *remain_variable_storage_size =3D
>> +                       mm_query_info->remaining_variable_storage;
>> +       *max_variable_size =3D mm_query_info->max_variable_size;
>> +
>> +       return ret;
>> +}
>> +
>>  /**
>>   * efi_set_variable_ffa_runtime() - runtime implementation of SetVariab=
le()
>>   *
>> @@ -1281,9 +1334,10 @@ efi_set_variable_ffa_runtime(u16 *variable_name, =
const efi_guid_t *guid,
>>  }
>>
>>  /**
>> - * efi_query_variable_info() - get information about EFI variables
>> + * efi_query_variable_info_runtime() - get information about EFI variab=
les
>>   *
>> - * This function implements the QueryVariableInfo() runtime service.
>> + * This function implements the QueryVariableInfo() runtime service for
>> + * OP-TEE without FF-A runtime transport.
>>   *
>>   * See the Unified Extensible Firmware Interface (UEFI) specification f=
or
>>   * details.
>> @@ -1357,18 +1411,20 @@ void efi_variables_boot_exit_notify(void)
>>
>>         /* Update runtime service table */
>>         if (IS_ENABLED(CONFIG_ARM_FFA_RT_MODE)) {
>> +               efi_runtime_services.query_variable_info =3D
>> +                               efi_query_variable_info_ffa_runtime;
>>                 efi_runtime_services.get_variable =3D efi_get_variable_f=
fa_runtime;
>>                 efi_runtime_services.get_next_variable_name =3D
>>                                 efi_get_next_variable_name_ffa_runtime;
>>                 efi_runtime_services.set_variable =3D efi_set_variable_f=
fa_runtime;
>>         } else {
>> +               efi_runtime_services.query_variable_info =3D
>> +                               efi_query_variable_info_runtime;
>>                 efi_runtime_services.get_variable =3D efi_get_variable_r=
untime;
>>                 efi_runtime_services.get_next_variable_name =3D
>>                                 efi_get_next_variable_name_runtime;
>>                 efi_runtime_services.set_variable =3D efi_set_variable_r=
untime;
>>         }
>> -       efi_runtime_services.query_variable_info =3D
>> -                       efi_query_variable_info_runtime;
>>         efi_update_table_header_crc32(&efi_runtime_services.hdr);
>>
>>         /* Record that ExitBootServices() has been called */
>> --
>> 2.43.0
>>

IMPORTANT NOTICE: The contents of this email and any attachments are confid=
ential and may also be privileged. If you are not the intended recipient, p=
lease notify the sender immediately and do not disclose the contents to any=
 other person, use it for any purpose, or store or copy the information in =
any medium. Thank you.
