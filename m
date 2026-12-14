Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 242AD606A31D
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 16:09:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=z4T7KeIV;
	dkim=pass (1024-bit key, unprotected) header.d=cherry.de header.i=@cherry.de header.a=rsa-sha256 header.s=selector1 header.b=Gqu+uSEg
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id EA4DF608BE;
	Mon, 14 Dec 2026 16:09:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 21lRW2_pCGLB; Mon, 14 Dec 2026 16:09:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org F366460867
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797264577;
	b=aBjkJs83JU2+E2wlEfpUlN202zUR9Y/0DscPHwWmr7S+zAAseiLwytkDeN9UPt3NvSA/
	 21OuLTzLU0hKca7QPEdNIBrFTzYUqh0IyelDKX9bsrH8JIkYcjU4wEv/5hYuMN1kf8dNE
	 pI9bHnIRj8r/uU4xXyvv7SCzAmejmnxb0hiZzN8wFJfpP/RsJFiiNgyODxW1IDqZs/28v
	 S8vevrEQTPSVNBFTx19pjafOxw7eh0IpVWDGrL7nb1dxnPAsXWxpwDReq46ZewDNCFChf
	 fP0oIH/CTgrvayoxmBzhuBTbwmtl51rQ12R/L6C1yjd7q0f2V9feOne6L1b+4ZQqtMA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797264577;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:Message-ID:Date:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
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
	bh=mQMGKgN4tCBVHBRigZh1kSINTZpyviKdhHX+6CXPtyk=;
	b=nFAJJXzV4hA8111SZ80BfYjvNA/uRAcVrrZNQKCbuyC8Hzn3EXDAbUmYOerZReSaVyFG
	 zOrpt9++XHV9hwCymm7GZYaYAHoIhaGUC0jU5SAZb5LER96rDfwHAIBTcC/VxuT4wV3sb
	 dEIZaw9WzPuUs4emOSK96GWSKAmqwUxsPiHJhZPIzZuY+43W+0ZTmLNEY8gwLg32opVp1
	 mOE7JKRbIv2O9h29MnSpR78ggvBkos8fo08EQn3M5ix+j9ECJp1PGPlr5don2VdP/Vq0o
	 QHSwA3QhpDv5VwDyVUo/YFxWYXLRFCdpOqv1CPk/8giPXPQs/7VrDTiapsoLuuDpoEw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797264577;
	bh=mQMGKgN4tCBVHBRigZh1kSINTZpyviKdhHX+6CXPtyk=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=z4T7KeIVrBZbNB8UHP2CxbwRmHldB/ih2JvswU9+zqWhTWbPRHA1pQ5Brvj8ikC0e
	 h2lDtUb+uyDiSRxp8TUkgUGRPSPTQT0Q3oc24JxcqEMkQ9N7ohPtJNCT6H9iuijOmp
	 yMaMKFnOER33Bid+PXOFRaDbp0Sw1IjlZPoCkm5jfsrI/PP7GrojUvY12lBwlYTVbe
	 DQP7YFmWV+lOCng2FOU4g5yDFYfkuGczLUgy7cdAu2KjuUd2281+Cux+0R6aZ5RUt9
	 Iy/hmzeegMbtGBsQnZ9Os3xLf8+byBOxEQ/crG+W82NoK1rJMjYI4BVV0kuB9KQXCZ
	 HCkxl77dhrwNA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id F366460867;
	Mon, 14 Dec 2026 16:09:36 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 4695CD3
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 16:09:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 43AD780EBC
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 16:09:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 56iYu7SscGSl for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 16:09:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 51D2080F07
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c200::3"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::3;
 helo=du2pr03cu002.outbound.protection.outlook.com;
 envelope-from=quentin.schulz@cherry.de; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=cherry.de
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=cherry.de header.i=@cherry.de header.a=rsa-sha256
 header.s=selector1 header.b=Gqu+uSEg
Received: from DU2PR03CU002.outbound.protection.outlook.com
 (mail-northeuropeazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::3])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 51D2080F07
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 16:09:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cherry.de; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mQMGKgN4tCBVHBRigZh1kSINTZpyviKdhHX+6CXPtyk=;
 b=Gqu+uSEgerzk2I6wxyc4GCC8gvija2gLCzJqWBDwE4HkiiScWyWpa/GXE6rEC9yjyvbikuLLbQbw4TK3YSOBZz3wojBNAS3nR/bOS7ugaxbSXqmJxWw3yBJ39GtXJBVpAL3oQJPDJgn7PupJ5CU9xc8cc5m6BmMyPrWCgGCwS7w=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=cherry.de;
Received: from PA3PR04MB11153.eurprd04.prod.outlook.com (2603:10a6:102:4ab::7)
 by PA4PR04MB7598.eurprd04.prod.outlook.com with HTTP via P2P;
 Mon, 14 Dec 2026 16:09:29 +0000
Received: from PA3PR04MB11153.eurprd04.prod.outlook.com
 ([fe80::6b02:c0eb:95a4:3c3d]) by PA3PR04MB11153.eurprd04.prod.outlook.com
 ([fe80::6b02:c0eb:95a4:3c3d%5]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 16:09:29 +0000
Message-ID: <16a47ab9-7334-42a1-b81e-9e8ad77908c9@cherry.de>
Date: Mon, 14 Dec 2026 17:09:28 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 5/7] doc: convert SVG images for LaTeX and texinfo
To: Julien Stephan <jstephan@baylibre.com>, u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>
References: <20261214-fix-doc-building-v2-0-6c7ed0f476f6@baylibre.com>
 <20261214-fix-doc-building-v2-5-6c7ed0f476f6@baylibre.com>
Content-Language: en-US
From: Quentin Schulz <quentin.schulz@cherry.de>
In-Reply-To: <20261214-fix-doc-building-v2-5-6c7ed0f476f6@baylibre.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: VIUP296CA0080.AUTP296.PROD.OUTLOOK.COM
 (2603:10a6:800:349::10) To PA3PR04MB11153.eurprd04.prod.outlook.com
 (2603:10a6:102:4ab::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: PA3PR04MB11153:EE_|PA4PR04MB7598:EE_
X-MS-PublicTrafficType: Email
client-request-id: 440365b9-869c-49e8-84ca-09ffd6558e48
request-id: 0bfa84da-cd89-41c2-8e2f-08df59fca1da
X-MS-Office365-Filtering-Correlation-Id: 0bfa84da-cd89-41c2-8e2f-08df59fca1da
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|23010399003|1800799024|4143699003|11063799006|5023799004|261009223027099003|261021135927099003|261021121427099003|3023799007|18002099003|22082099003|56012099006|261102123227099003|261022115727099003|261026121527099003|261022105027099003|261026140227099003|261022075727099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: ibkSwOAe5PSfm3VWkEzfMU0u48fmkfTGi7P95rrLgqX/baemeeFnrrekukPK0na6goO4P4Bfr4GPquSe+VwGxpCGbKjaCQ85k16ogbO5sgfNVnRiej7W1SLQIzcHLAkJNwkYrsoeNb5uqRSrPyaXl+cByKDxXZKndvSBld1GvVWmI5wiRk+k61wkTcSF11Ecl+r6eSeIXraWZ00atGpl5DrUJIPeY15KrZHsFU4zkDDW6aS7siRMsaH0UWa8MIFnZ2DFpRGCW7E5l38lAZcW6kYLZe+EtbM3EAY+Z2ocbZRbsjY2PnSfSurBkG9GKMrzzM0rOHtxa+z60HgeNsRjKXpHWEVv7s+i3KL8tZPXplccXilZ6cAmVPKkJSUUgXA1YZC14h+hq8qLsIU/812A4y3CmOu8yBN3WqzG0oPh5WaWV9OAmfpYGaljKcOKRteIwtwY57Bc/O/sbDopYcsKNe6b5mJPV8tiJ5CxqAdiBPi8/PLeRKMaVvrd/Je4gtKugzZCRd6CXQ0Ef0N3CmPMZZoX1ibI3CatILGgxxikwggi4m9NNcigf2Lzj5nAg4zWb9V5AaRXdP3RCxt8zeTVA/ukGgDeI+XQqCmyIl089fzewI7PZR6a4K7Lp1rFV5HgMIy//mSQtFSPSouKPJwFG3sJxYkrgBWdzAcvr8bTEow=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(4143699003)(11063799006)(5023799004)(261009223027099003)(261021135927099003)(261021121427099003)(3023799007)(18002099003)(22082099003)(56012099006)(261102123227099003)(261022115727099003)(261026121527099003)(261022105027099003)(261026140227099003)(261022075727099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?YzYxdlJmcUkxNnVsK3hsODRwWnJRNjdlZXV2eUJ4amc5VFpFcmpNUU5qR1JW?=
 =?utf-8?B?RmRRdHJjVWdPcG93RXdSZkZidzhSN1RFbmpSbHBsZDNOcXZyaHYxck02dVJ2?=
 =?utf-8?B?SXdMWlhYRnEzbjZ0R3ErbXd4VWJEZG1aRUhmS0RIbkZWTEI4S01OWGZCZTl3?=
 =?utf-8?B?L0lOd0VrWVNHVmZzOVd2MmovT09wMVR1T1AwMVNISlV6c2lHY2JGcFdQTXNy?=
 =?utf-8?B?RFlWa1dFTmN3dmdMTityNlpLWmVnRXprVWRGR1V6Qml3NDlKd3h5Q05tc0ZC?=
 =?utf-8?B?VnYycHpIVHVhZGE3Tm1tbEtyLytmd1RwQWJqajFBdjAxcWo4STJMMWZKSkdp?=
 =?utf-8?B?MUxoUmtYd1dnbWxOdC90QXBJbThkTkdFaVlrTTk3K2F6YVBRZzYzVkJlVG13?=
 =?utf-8?B?QzVuR1lPaDNNUWV0RFVPZVQ4OUFoUVZ6Qmw1TXVsTWdpclplL08vbzdNQmVy?=
 =?utf-8?B?MkRVa2pnY1ZQYm1CYVpnN3pQdTUzcUZ5ekpFRkpKbDlWZ29nQXhucGJ1RWtx?=
 =?utf-8?B?RTZic0tRUnZ6cGdkUDFmZjFoTjdudmFzdnRnRFQ4Y29uaEExVWZQa09sQ3Qy?=
 =?utf-8?B?YWpOYVlzZ3h1YU44azQ4L0k3K0dXUFF0OXowR2ExQnVTbnFjMEs0Y2xkbDMr?=
 =?utf-8?B?K1lwUWpHQjA4aFZNN0VoOER3bGt3NWg2RHlvSkwvcHNSZzhxYmI4RFdsRWdz?=
 =?utf-8?B?b0RMM29IQmZ4SlF1S0hsVzhmVUZmcUk4N0JibEFQMVRiK0xNVDViQ3JvcEgx?=
 =?utf-8?B?aHVtQmt6VWJVbitneEw0OUdRVWlhbnlURm93VGN6SXZXODFLbXlIYVAvTzRB?=
 =?utf-8?B?S0ZueEY5Q1FZM0lsQjNBZndFb3NFMHlxaCtuVTkyd1Z4RzRSR1lQekxDd1Vl?=
 =?utf-8?B?b1liT3lZUEJIRkgyY2gralBRZks2MTg1QmlYdkN6UnVra3pYUWY0bHJKWmVF?=
 =?utf-8?B?bU8yL0RFb3o4czZuVTFsV3NvdWw1eHVRRG9oMUV5dGNERzFyS2JNQVpBMW9F?=
 =?utf-8?B?VG5DQmF4Vnl6M1duV1JOS0hnNFEzYkNxckZuZWU4cFl3SkJLTXgwblJDY3hm?=
 =?utf-8?B?SHpad0cyNUhSUzV3cjIzWGtOdmdqdDEwNi9Xb3FDcVcwVmtlbG5mL3crM2da?=
 =?utf-8?B?K3pPUG9vcjNPVDNmTVVMOS9TalpzUGxoTmEzNW1EVWNwRy9WbzJlRG92bk0w?=
 =?utf-8?B?KzV5OUdnbjNsQVhQWGRJUENmMnJiNTdwMWFkY3RmOFZxREhXV1BHTWZ2ZXll?=
 =?utf-8?B?Z0RtaVpJTjhSb05lQm91QmVkS2JTSGgyOGRzSTZPUGwwcXNWSnErcUNPUERE?=
 =?utf-8?B?ZnFESVkyRGx3emNwbmtrZEpxY1gwSmJwMWxHbUpuOGJlVmdxOWxWbXR4MUNr?=
 =?utf-8?B?WFAzT1ZFOGNzS0pjZEh0QjN1aFJEOWNrNjlqK2FLQkhvRlVZYTB4K1VSNU1E?=
 =?utf-8?B?ZW9ZOFRUcE4rS1dxa1pZZzNBY0Zsem8xVUxPaVFnNkRaa1FlT1E1eXY2cTRG?=
 =?utf-8?B?ejFxZ1ZzNDloNnJ0cko2QVcrV3FVNE1YSnpSOTl0ZXplSVY2QjhUN0JPT0Zo?=
 =?utf-8?B?dEFEeFVJdlhHNmFoR29VTXBpeVpEVTdpRW4yMFZHMkl4N3ZBSEtsRXh1eDBv?=
 =?utf-8?B?UWVXVS83UXNraUtUUUluYndhZG1QU0dNYk1BVmNCajRaR0lnMzc2YXRXYWZn?=
 =?utf-8?B?blpyeThyZW4rcXd2UEVGLzRpbThMOTNyK09vZlR6RUZBNlRvSEVwUGtoRjMv?=
 =?utf-8?B?MEtrUGFXcllSaDcxbnVYUGp4bWdoeXBMZnFJWCtOcEtSUXptZU9DVVI3WXdL?=
 =?utf-8?B?ODNicmY1SEs4b2NQODlHNXVRMnRvZGZpcnczL216SzZGMFNSM2ZGZnV1OTR0?=
 =?utf-8?B?Y2FiM3VlT0ZtTVUzTnoyUmgvcllxa1M2U2J5dnNEWnY5cHk3Y253dFlaTlQ2?=
 =?utf-8?B?cm5yM0NzNDRzZ2tKMkFZMkhwcUFDVzFzQ0szR0wrek1pZW9CMkJhSWR6UUs4?=
 =?utf-8?B?TllFOUtpTzZUcjlYTFRoNXlqa0xjMytrY2xXTGNBUVVuYnlpYS9UbUJCWmpF?=
 =?utf-8?B?QUlIVlBOQ29CeUVvSWs4Q1ZuNU1oVVo4NVE0c2thMXpncCtHMmpiV0RhZGZB?=
 =?utf-8?B?dGtZSm02eDB1Z2p4YlB2RmR6akVDMGwxYXJGSnk5TXFwQjZkZnYzSTlWRHZm?=
 =?utf-8?B?SS9DWmN5MmFBRVZkcDk5enFTNXRReWdndENIRlBLU0N2SE9BRm5mZFV5bWVT?=
 =?utf-8?B?QmFBNXU2eGVTZUVuWEZNemZGYkRybVE0OThuRzRsSDFRTS9IaUhSOVFQVDFh?=
 =?utf-8?B?T1IrWUdXYVVLU21Vc1pmUk43VVNDT2lNQ3FrNW5HS3lBY20yMlU2UT09?=
X-OriginatorOrg: cherry.de
X-MS-Exchange-CrossTenant-Network-Message-Id: 0bfa84da-cd89-41c2-8e2f-08df59fca1da
X-MS-Exchange-CrossTenant-AuthSource: PA3PR04MB11153.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 16:09:29.3860 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 5e0e1b52-21b5-4e7b-83bb-514ec460677e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: KwOKbRW00hE5XTv+gKjgNz5vPzrRScb31tdOEFgUcdIdV1qCFxfLVCp3cahiZS8C7/K9tBqurUAePYl4cdWyzf0DdRoGIUu9PYt4gL4kso4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA4PR04MB7598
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
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Julien,

On 12/14/26 5:04 PM, Julien Stephan wrote:
> LaTeX cannot include SVG files, and kfigure only converts the images
> of its own kernel-figure and kernel-image directives. Many pages use
> plain image directives with SVG files, so pdfdocs fails with:
> 
>    ! LaTeX Error: Cannot determine size of graphic in
>    boot_diagram_am62.svg (no BoundingBox).
> 
> The texinfo output has the same problem, making texi2pdf fail on the
> logo:
> 
>    u-boot.texi:10089: Could not find image file
>    u-boot-figures/u-boot_logo_with_text for pdf.
> 
> Enable the sphinx.ext.imgconverter extension, which converts such
> images using ImageMagick (already listed as a documentation
> dependency) for builders not supporting SVG. The HTML output is not
> affected.
> 
> Also list inkscape in the documentation dependencies, needed by
> ImageMagick to convert SVG images unless it is built with librsvg.
> 

In yocto-docs, we use sphinxcontrib.rsvgconverter instead (it needs to 
be >=2.0.0 and I highly suggest using >=2.1.0 instead, due to 
https://github.com/missinglinkelectronics/sphinxcontrib-svg2pdfconverter/pull/34). 
This allows to depend on rsvg-convert only, which is provided by 
librsvg2-bin. From our image, you go from 133MiB added with inkscape 
(with --no-install-recommends, otherwise 178MiB) to 7MiB. Can you test 
with that instead please?

Cheers,
Quentin
