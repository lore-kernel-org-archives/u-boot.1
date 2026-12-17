Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DCBB606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 15:26:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=i/yMMTGu;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=gjQb+R9a;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=gjQb+R9a
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id DBDB0410F7;
	Thu, 17 Dec 2026 15:26:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DcExe8DVu0Ud; Thu, 17 Dec 2026 15:26:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0A13E4110B
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797521174;
	b=BWMYMiMj0lI0tkL+6RPA5BR6ktD/eezCPNudtcFGhj2TU4Om5Sv2ECuWDriPVgwQWxHz
	 krSvsVTIZqjbahasr7y7IcaeWbbHs+I8Y970a0fn2s4gnhd0knLLFigqMxPJCNt2g5qcu
	 WAybJKpzyBPO93OKu4K+tziF1tB1Jd97JPIV+8oW6mA2UZkSrp1qiaIpk1Kj+FDK9NYRr
	 aYnZccSQ70z05xzlhzbYaxVDkn5GHqFGZCe9bBglCVuftpeJG8MjxLN+P4I6+QySOtISQ
	 lRQOzXN4tlbwegOmIEyIXsWO3eAe+jY9l7VnJaAa1EslasCb8b7Y5gqZKVjMJkyRUdw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797521174;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:X-MS-Exchange-Authentication-Results:
	 Received-SPF:Received:DKIM-Signature:Authentication-Results-Original:
	 Received:Received:Message-ID:Date:User-Agent:From:Subject:To:Cc:
	 References:Content-Language:In-Reply-To:Content-Type:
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=m03okFf0r6zyQwcJ2NoYMpDAsF9raS59sxtrewNLPhU=;
	b=QZ0xNJ92hE10B3RFcboxgZsCypKufURxrk+QzhJcSktspPJYbMeB16hDNMmqW3ybv502
	 lU/DIz9eNk/lFzCVWViEzH8OIfQt4liJRcrGeOnpkBxFwcHhyTLhZxqi/K3eE2TkUEpKt
	 Zk04uh/SfHXzkyAim78u8FW2KeHWS+uuacPGcnphsJW4rydzewSsTpVIVUYbWS0V/DVmA
	 tYKQgO5EpxjCYhW2oHIYXm4OXboVLU1q74/uBM6zAaTYYwFWqulsbLa8X0ywCRoWYCyC2
	 6vqmupiBOm1F0JQd1xKhxmsejyqtt0OKyXzZj06fHls1haVQbnvxwaE8VazSKJTbxPg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797521174;
	bh=m03okFf0r6zyQwcJ2NoYMpDAsF9raS59sxtrewNLPhU=;
	h=Date:From:Subject:To:Cc:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=i/yMMTGu4H01wSqZoAtGOM3TpA5etZKIxJSgmdmf2agVkHcTn2uJezuN1OGi++iao
	 0zJWkd/r1hLkYRT6QCqU+4fqi6RhF9dPo+vnM6oTGnSTqrqaOKeT5sfLhX4/vLtBko
	 mUrB187al5V47s9QfVHDgRmTbHmvNp7z/1r2Hx8+QOldhls6tHhGb81WeKEoaVGgt/
	 Zh429SIrHIIOc2ed/FjdRVJ+6EDFSnoSr5WsXQ97ENURoetP3i2gcFqrrdcL0zPc1W
	 pCI45ei20TzLj+je+1pBsLf9/CWqQqhCMPqMCROMBcWcWhRYdjup4S/yjF9Ivq+bXJ
	 DFGoBLTEbC8SQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0A13E4110B;
	Thu, 17 Dec 2026 15:26:14 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 1416675E
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 15:26:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 05C0A60F36
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 15:26:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0Egy0-712tTD for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 15:26:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 316F660AEE
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=2
 smtp.remote-ip="2a01:111:f403:c20a::7"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c20a::7;
 helo=pa4pr04cu001.outbound.protection.outlook.com;
 envelope-from=jerome.forissier@arm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com
 header.a=rsa-sha256 header.s=selector1 header.b=gjQb+R9a; 
 dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com
 header.a=rsa-sha256 header.s=selector1 header.b=gjQb+R9a
Received: from PA4PR04CU001.outbound.protection.outlook.com
 (mail-francecentralazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c20a::7])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 316F660AEE
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 15:26:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=m03okFf0r6zyQwcJ2NoYMpDAsF9raS59sxtrewNLPhU=;
 b=gjQb+R9ai8hZPCFBHUmJfbgLMUG7Q4lMcqXmXh767Oo85RCptnRFfW8bRDATGjH8rjSd5Opnw0ykKx7UnFLdmQFGx05TmBaeAOrvJnkkU12O5hpGsKWl59buoO8PpwSFBZ/FQxClFgSfsJSQ/SuF6y7ySVJ8SWFSANEeaIIKDPQ=
Received: from DU2PR04CA0007.eurprd04.prod.outlook.com (2603:10a6:10:3b::12)
 by AS8PR08MB8087.eurprd08.prod.outlook.com (2603:10a6:20b:54c::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Thu, 17 Dec
 2026 15:26:01 +0000
Received: from DB3PEPF0000885D.eurprd02.prod.outlook.com
 (2603:10a6:10:3b:cafe::93) by DU2PR04CA0007.outlook.office365.com
 (2603:10a6:10:3b::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 15:26:01 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com;
 dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 DB3PEPF0000885D.mail.protection.outlook.com (10.167.242.8) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Thu, 17 Dec 2026 15:26:00 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=m03okFf0r6zyQwcJ2NoYMpDAsF9raS59sxtrewNLPhU=;
 b=gjQb+R9ai8hZPCFBHUmJfbgLMUG7Q4lMcqXmXh767Oo85RCptnRFfW8bRDATGjH8rjSd5Opnw0ykKx7UnFLdmQFGx05TmBaeAOrvJnkkU12O5hpGsKWl59buoO8PpwSFBZ/FQxClFgSfsJSQ/SuF6y7ySVJ8SWFSANEeaIIKDPQ=
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
Received: from AM0PR08MB11733.eurprd08.prod.outlook.com
 (2603:10a6:20b:740::16) by FRZPR08MB11191.eurprd08.prod.outlook.com with HTTP
 via P2P; Thu, 17 Dec 2026 15:25:27 +0000
Received: from AM0PR08MB11733.eurprd08.prod.outlook.com
 ([fe80::29d7:e9ba:ff69:a0c3]) by AM0PR08MB11733.eurprd08.prod.outlook.com
 ([fe80::29d7:e9ba:ff69:a0c3%4]) with mapi id 15.21.0709.014; Thu, 17 Dec 2026
 15:25:27 +0000
Message-ID: <980b5e54-4ccf-4cda-a52b-bb83f67d3001@arm.com>
Date: Thu, 17 Dec 2026 16:25:26 +0100
User-Agent: Mozilla Thunderbird
From: Jerome Forissier <jerome.forissier@arm.com>
Subject: Re: [PATCH 0/3] net: dwc_eth_qos and Motorcomm PHY fixes
To: Joshua Yeong <joshua.yeong@starfivetech.com>
Cc: u-boot@lists.u-boot-project.org, trini@konsulko.com,
 Frank.Sae@motor-comm.com, pro@denx.de, nd@arm.com
References: <20261217053238.3855619-1-joshua.yeong@starfivetech.com>
Content-Language: en-US
In-Reply-To: <20261217053238.3855619-1-joshua.yeong@starfivetech.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: PA1P190CA0009.EURP190.PROD.OUTLOOK.COM
 (2603:10a6:102:4d1::14) To AM0PR08MB11733.eurprd08.prod.outlook.com
 (2603:10a6:20b:740::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM0PR08MB11733:EE_|FRZPR08MB11191:EE_|DB3PEPF0000885D:EE_|AS8PR08MB8087:EE_
client-request-id: 0c7d8df8-39a1-4f63-8897-a126669f3623
request-id: 7c5871cc-90d8-4205-8e07-08df5c51fa2e
X-MS-Office365-Filtering-Correlation-Id: 47853f52-8a90-4f5f-53fa-08df5c520e4b
x-checkrecipientrouted: true
NoDisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|18002099003|22082099003|10067099003|261021121427099003|261009223027099003|261102123227099003|261021123027099003|261028144727099003|261022105027099003|261026140227099003|261026121527099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info-Original: R/UQrjDz6cBQ0kmF8cLGbmXrZ63ekd7b5gMVro7S4he7bQaQ2MfxWKb9mFuLCACSkHDOx5PtK/DkbNcHZSg7PLNTS58nlIyu3etB13Y2upk7Tcj5Tjsxv9ifZBspxM8nsbWpBNaYjOhy10thiQ5uHp7SXqACo4oix34mdNCKFvFkNSlmjgNpBPnNuAgpTRXyk4JE5L+hT2/UUnmV7MFUBD9r1sDHS6+yv8+I/eUluL7xzUralzAWxuTrfFHCSMIiZqIuaF05pEOwXc/HgR+3aRZf3OxLMStZZ6GS4zKiZOTRWsDxTpOkYsUOcbhxKyOgPkbhz4XYKMx9m9JDRSRFPd4X8yQ6pKnkQU6Z7Dw8Vy5Q4ydHTBCII20oOX+rMPUmOgnyYkNBI5wjyKyFQEbxX4HN5n/fUVO1noRBqqDqo431HDixqBIAIlXXceiMs+h2K9r3Yf9W1Xzoy7q4UibUNOHk36S/QLtopfGnA9g7NSgTwSTFdyRN9FH2Yxuiz8bMTpQaEARMrTvCXu0RXls6kLJm/Scsw6h920kCTKgVDufg1XXmwULRmkKAQd6kpX2M4/PYTnBNTPfKJ+glHEYvNi5vd3MPYOwE5SLeXigVmfZAj0NHOX9/OGtJJ8Ebx6Ij
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255; CTRY:; LANG:en;
 SCL:1; SRV:; IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(18002099003)(22082099003)(10067099003)(261021121427099003)(261009223027099003)(261102123227099003)(261021123027099003)(261028144727099003)(261022105027099003)(261026140227099003)(261026121527099003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-Exchange-RoutingPolicyChecked: VZU8c0AiN5sJ1bq6sLFXJRT4t86O0bOUQ7uHG7dhwpHyvKLC4H4/nftkGizJSErAczeocTCYj75ykxqXZy9vaBVrlePT9QvpG579BbfXy93Fqb+0sznRIhuWJdy3LZP2PfyZIbOh4UYt9g8SxcZJi0CDk6AloGDcSTntMoWpDmKof+9XdL9xwJ8Y5/kqgIX3vT3UGK3wkciKCNr7VAN+bZ7DWFZ5kH8do5tMj2tc9/FoLgW30JGTTYFgGKGYbFyA2uJlIZuC6J69j5vQ4Mg03XXnNUKpvSULyPFGeKFzq1CHnZyg6TRoMVY3Tcbrsp8s3nZ6IKo/L1vi74jI+Qmeug==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FRZPR08MB11191
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: DB3PEPF0000885D.eurprd02.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: 7c5871cc-90d8-4205-8e07-08df5c51fa2e
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|35042699022|23010399003|14060799003|82310400026|36860700016|1800799024|261026140227099003|261028144727099003|261026121527099003|261102123227099003|261021121427099003|261021123027099003|261022105027099003|56012099006|11063799006|10067099003|18002099003|22082099003|261009223027099003|13003099007;
X-Microsoft-Antispam-Message-Info: 0P+c8EGfkt0nWLjKCPucykee+fWLtTnY2ulV/FkE7pOw532e777lBbUDiyh/Gp6HFzsX3aQo9T+1Ji4l1Arq8nSGdV+gIQClnQmRky3XtHThk+e74E/y8mpjw2Rz84NxKGn9+t05PaBt69imYXucWEWHxVlvokA/5hA+WpJoIpVQIjZN/2fZmuoYaWaa9g8ejob3CRTl8pdmLO1PDNUq4UOWNC2YhFkk/3BLfp3YCJzZDkiW3y4x0Tlb3xw/9Jfh47e0nbCVrvBGytV5XlMukfABWyhB5+3rU3P4tC7iGtZ+75JuMSVL0k/kwLk0VQHJoXBHAi+G/qBEjNE6q0jnBcA4hKimyCE059mchoSxTk6bZR7rf+fElAKnduiQAfpejwDroEREVGTR/y4tvomALgW7vM6lvxbd/YlbnI/uqaTsDhmTSeNlQE0unlR344Ioa+M77Lf7Zzl4hYZMl/jxZyUmzVePHWzA+fKgycP+XJ9sYoog+f9Nfm0LtovVbSiamRJbWyGiRjOASoznFMX0TDcIBHW7pGIXDHRbFaKyrDUe8JIsgKkkawHaCCHuCDei2iOfHIdO2VJairblTOQhjjLdcrbtZ81gmC++EUaRdQYJGHdxVHMJUsX1oeVVXimcHSLhw7rBIGLHA0kHH8Qx5tJ1KGAeLSi/BkKCNoEoGQw=
X-Forefront-Antispam-Report: CIP:4.158.2.129; CTRY:GB; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:outbound-uk1.az.dlp.m.darktrace.com;
 PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(35042699022)(23010399003)(14060799003)(82310400026)(36860700016)(1800799024)(261026140227099003)(261028144727099003)(261026121527099003)(261102123227099003)(261021121427099003)(261021123027099003)(261022105027099003)(56012099006)(11063799006)(10067099003)(18002099003)(22082099003)(261009223027099003)(13003099007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: p7l5FxnR3PH4D/b+Cu9+JSPWgKwIP72IoSUauN0CXJsvaahVHJkMUMYi42GQ4zfRbbGeofRO5xF2X3eHORbaaIJV76BHiPYZ86IFE6/GcJIkeC4lErOk/bSzNCvAc7QFME/VUZz5TEWRinjNI4nLmV2EOUW+WXMtjaCO2og+ZYp8bp3pI6EJ8qXu6nMn3M1fR+bN1GM2gp1MTyTnbW2Uq7gS7ufFutDYq8Lrd7wuEWHpKNRoUTRF1UehuPGsDryCO35fcfJnUsGCIw/qOBRLs/Zl0gzakNVqCcJaL2LrxaoF2ZjIBr+aKKpzMqYlEp/hxaEYoXmjUvqPhaNysrOx9xkWNeDh8bcrY0hG2+yKSKRp4U0QEdR3WJE+rDfDraWO19HnA6rVcul7MFs/FHZkwmPE1j0sthq4oQCQoE97+qibm5dQozhp1SYy9z4Q+mwX
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 15:26:00.5825 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 47853f52-8a90-4f5f-53fa-08df5c520e4b
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d; Ip=[4.158.2.129];
 Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource: DB3PEPF0000885D.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR08MB8087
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Three small fixes found while bringing up the four EQoS ports of the
> StarFive JHB100, which use RGMII, RMII and SGMII links:
>
> - Patch 1 makes the dwc_eth_qos invalid address message test
>   CONFIG_FDT_64BIT, which sets the width of fdt_addr_t. It tested an
>   SPL symbol that does not exist, so an SPL build with FDT_64BIT got a
>   printf format warning.
> - Patch 2 makes the Motorcomm YT8521S and YT8531S work in SGMII mode.
>   Their config set up the RGMII clock delays whatever the interface,
>   which fails with -EOPNOTSUPP on SGMII.
> - Patch 3 makes the Motorcomm YT8531 status parse fail on a speed code
>   it does not know, instead of leaving the speed unset.
>
> Joshua Yeong (3):
>   net: dwc_eth_qos: Fix the FDT_64BIT guard in the invalid address
>     message
>   net: phy: motorcomm: Only program the RGMII delays in RGMII mode
>   net: phy: motorcomm: Fail the status parse on an unknown YT8531 speed
>
>  drivers/net/dwc_eth_qos.c   |  2 +-
>  drivers/net/phy/motorcomm.c | 18 ++++++++++++------
>  2 files changed, 13 insertions(+), 7 deletions(-)

Applied to u-boot-net branch for-main [1], thanks!

[1] https://git.u-boot-project.org/u-boot/custodians/u-boot-net/-/commits/for-main

[1/3] net: dwc_eth_qos: Fix the FDT_64BIT guard in the invalid address message
      commit: 03e6098dd862e2a49df2752ea9c22ed2f357d4de

[3/3] net: phy: motorcomm: Fail the status parse on an unknown YT8531 speed
      commit: a7e2bf46ebe78f1254654d51d0beb4c08653325c

Best regards,
-- 
Jerome Forissier <jerome.forissier@arm.com>
