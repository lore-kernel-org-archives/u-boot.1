Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 670EA606A326
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 10:56:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=c0DEQ6Gn;
	dkim=pass (1024-bit key, unprotected) header.d=cherry.de header.i=@cherry.de header.a=rsa-sha256 header.s=selector1 header.b=Zb7wdfS2
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id B612D60AE1;
	Tue, 15 Dec 2026 10:56:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XD_iYNvUWb7J; Tue, 15 Dec 2026 10:56:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org DF7CA60A96
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797332173;
	b=drAQfK43MgdMcQaRcxPmV2+9Uzacg4L5U6tJLHSNKo9y60sJ4AB545ES4EpnWTl1oR3K
	 VDRww4fHCqlszcEOEwsCDcTZ6xB0MgRsZVkNk4KmwiWvVlInWCkDsDgWmnNVWUD5/rziU
	 fAg8nvuE6/uRk6xkyhr6wNQx6hTQvtQPAL/C1p28tsF5YvvUp/bF/9bzhJg44A2pp6k+P
	 QRJ6ShWV5qatdlRwbHGFCwPwvwtgzxRiSZko4L7Z4qVr49/0yfSpTSWagXtC5w8fpOuyl
	 h7yScZUKlgdlHkTdHw2eEkm5HC54HHyitY6jIptgiTt+l8U59XQF2ZPRiC0mFdPvmEA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797332173;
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
	bh=ne2TWFJo2cZSGbuvADuf3vLl41wrbDITZWwcwrlKyp8=;
	b=opPb6xRW8I8NB9iHlzdTQ0QZdwmRjKmRrbl0YIrVkYfugHRf6pKiN85anGF0UAZtQH5+
	 FegvyalVJ1tPExtMiVDjufGBTGs0HwPkrkCe6YrTVhSzOoaQPoAeuYbbWNxVN2/Kz8n9m
	 38AzF3BO/jm8x74cU0VhLuJYZ9nNYrWb3V2do67kVJ1OIhIM7RFrIwtEtrhhvQ9u4Aydc
	 4MdRRHDPhLAlKNFb1yIXuHXfwJ9ILFsWCWXdsWQ4HFHmhFtsVh/w8YkrpViti/1YT40Um
	 p5U2NShvz9LzBpwmN9vjwWOYla4MwL4AJpNBfevC2kJ2YKUcLeE2WVuRCg2t5m9Thyw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797332173;
	bh=ne2TWFJo2cZSGbuvADuf3vLl41wrbDITZWwcwrlKyp8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=c0DEQ6GnrI7S7klJvir+qIau2yrxva3PbRw4vCVf+f9rxZNoMPa+KvQzxZVF1+Plo
	 fmnJIbYU1n3Od0sSkf61RTsIxl613LCC9xhxeQvBVXANgla6wxqd3kvGp3GsIJCW0L
	 fg46YWzx5jZZmECb0qCI3cGJJHDtY4VscK8SwvAtMxMi/lzDqRXPKlqLXkSEY0kbeQ
	 zlIHfvSzyfFXF4MlgZGUP3U9of5vOJGZPVd2mQd/hy+hLXujE1DY0KaTGDjOFFkbEU
	 fGsk2iAXd30Q2iITIQxYuD15wu04aqccSw/xI0cffa7PAP8cSw8vL/Ejym8ttw1Qd0
	 0iRiVedWlLiwg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id DF7CA60A96;
	Tue, 15 Dec 2026 10:56:12 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 648AC1BF
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 10:56:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 0071C403DD
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 10:56:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 02OoCB15UGlv for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 10:56:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org BA946402F6
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c20f::7"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c20f::7;
 helo=osppr02cu001.outbound.protection.outlook.com;
 envelope-from=quentin.schulz@cherry.de; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=cherry.de
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=cherry.de header.i=@cherry.de header.a=rsa-sha256
 header.s=selector1 header.b=Zb7wdfS2
Received: from OSPPR02CU001.outbound.protection.outlook.com
 (mail-norwayeastazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c20f::7])
 by smtp2.osuosl.org (Postfix) with ESMTPS id BA946402F6
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 10:56:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cherry.de; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ne2TWFJo2cZSGbuvADuf3vLl41wrbDITZWwcwrlKyp8=;
 b=Zb7wdfS2c2yzODGcxNCy/AFszhOVVwDdMzzJeZrOqwv76twDlhyY1d8kk52gLJyq48ziFYHstxxj8y+wVuzfz8400LUXigpjQ+iZvYX/4eey1UXvho8IBBS8rnzz9dGBQoq6Pa5jpMjeVXSJci/eDPsdhb2ybuGKQGKBNtqLbGc=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=cherry.de;
Received: from PA3PR04MB11153.eurprd04.prod.outlook.com (2603:10a6:102:4ab::7)
 by DU2PR04MB8808.eurprd04.prod.outlook.com with HTTP via P2P;
 Tue, 15 Dec 2026 10:56:02 +0000
Received: from PA3PR04MB11153.eurprd04.prod.outlook.com
 ([fe80::6b02:c0eb:95a4:3c3d]) by PA3PR04MB11153.eurprd04.prod.outlook.com
 ([fe80::6b02:c0eb:95a4:3c3d%5]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 10:56:02 +0000
Message-ID: <e97922b0-f0fc-428c-a40b-99e23fa325bb@cherry.de>
Date: Tue, 15 Dec 2026 11:56:01 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 5/7] buildman: read the commit list without patman
To: Guillaume La Roque <glaroque@baylibre.com>, u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Michal Simek <michal.simek@amd.com>,
 Alper Nebi Yasak <alpernebiyasak@gmail.com>,
 James Hilliard <james.hilliard1@gmail.com>, Moteen Shah <m-shah@ti.com>,
 Anshul Dalal <anshuld@ti.com>, Alexey Charkov <alchark@flipper.net>,
 Johan Jonker <jbx6244@gmail.com>, Neil Armstrong
 <neil.armstrong@linaro.org>, Peter Robinson <pbrobinson@gmail.com>
References: <20261214-remove-patman-v2-0-6b57f86e3c0f@baylibre.com>
 <20261214-remove-patman-v2-5-6b57f86e3c0f@baylibre.com>
Content-Language: en-US
From: Quentin Schulz <quentin.schulz@cherry.de>
In-Reply-To: <20261214-remove-patman-v2-5-6b57f86e3c0f@baylibre.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: FR0P281CA0144.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:96::19) To PA3PR04MB11153.eurprd04.prod.outlook.com
 (2603:10a6:102:4ab::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: PA3PR04MB11153:EE_|DU2PR04MB8808:EE_
X-MS-PublicTrafficType: Email
client-request-id: 7b91fb47-5c7f-4d8b-8cfa-5469ac4c92ae
request-id: 7120e7d5-16e3-4217-1d88-08df5a9a025d
X-MS-Office365-Filtering-Correlation-Id: 7120e7d5-16e3-4217-1d88-08df5a9a025d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|7416014|376014|1800799024|366016|23010399003|17002099007|18002099003|22082099003|261021123027099003|10067099003|260925021311599003|260925021911599003|260925022911599003|261026140227099003|261026121527099003|261028144727099003|261102123227099003|261022075727099003|261022105027099003|261021135927099003|261022113327099003|261021121427099003|261009223027099003|6133799003|56012099006|11063799006|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info: tMEZ1vS/auWmpd5+4OwUhp2KHcV9N59zO/KuVxKo2xEmqDBPbGOib1wl31m9WPwrmzh/gQSnLbdP2l7oKI/ruJkzm/XVinF0dK0Aqnom75rQf4qnkbugstTGVT8QW9Q5wltDeD7h7p9zTGa7lR+HChA6FL9FxBOdcokLMcPXL8cLgpdmT7bQKolXvPx14RcSPACZUbgTVJNY5opSumEPft/Ova+c5bWH09Wy0dXTbGQWyELiir2vXkO+YTwdL9vwPZK5069Q+x3gcp8+RBR59OmY9anSgyv7nqoKRTlo0clAoWBwdjMqlgO08k4WgNr3Eac1hJMSB4voTIAH4Ew2026o+kXeefq8OT4FtfKHVlyqaUl1PenpZvLoi3ZOe2kx2t9Gi8IxC8d8mq8+IXngtjB2eB2AHcKJXnWrIWZmEE88IcDa7+WU/o/lANQD0YpwHDe1F5nNICM+3nXMEQiKPAFF3ab4MmF58YawVfwch+R4OtGBTiVZ88sgstalPt4wEvyMc/3P/XIcX+rSLFO38/zDsZZVS/YRYj0dm+clQR4ZH203zbn8AilXtUj6XwrXYVNBiJcNr7yqnS/QvM1TuAyZozUf5Vj/VP7sCrFc1QgBLkHFz7uaPDGAkHVANXzU
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(7416014)(376014)(1800799024)(366016)(23010399003)(17002099007)(18002099003)(22082099003)(261021123027099003)(10067099003)(260925021311599003)(260925021911599003)(260925022911599003)(261026140227099003)(261026121527099003)(261028144727099003)(261102123227099003)(261022075727099003)(261022105027099003)(261021135927099003)(261022113327099003)(261021121427099003)(261009223027099003)(6133799003)(56012099006)(11063799006)(4143699003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?eXc0aHA1ZUdCNml1R2NhK0VuM3JITjBYWDlYOTVoSmZKZjR1cnZQMk0wTmFu?=
 =?utf-8?B?blQwdGNLczU1RXpiTDBVaTQyK0FndWhsazMwN1U1SjZoOWsxMW5PSGJBWSsv?=
 =?utf-8?B?bEJSYm9LWnFaOWVWeW9qTUNrbGpodTcvWDNobkN4eDRyaG1PU01jNWY3OUZW?=
 =?utf-8?B?bkpocEtDbVNMQjA5bmI0VEVoZnZGbE53ejlvSkdyeGg1NFl3V3lvcU1FL0pp?=
 =?utf-8?B?MjF0cnFMYzlCQm80OURjZy9kc0pDNnl6bkZpZzZqQU4rTzFINHZFSFlwRDdB?=
 =?utf-8?B?SUN3Q2Y3TE5vRVl5WFg5WG5nZlVvNXB5OUtmTE96NGlxeDhjUFc3VVlNTEtw?=
 =?utf-8?B?S29nSDZ5WjRldi9rNVpnR2tzVUNTYkd3eXc4TjM3UlY4em5vVjQvL1VCSDM5?=
 =?utf-8?B?dnptcWxzOG94VGM0T25Vd1dkK1lBMHhmaFhPT3NFK1VQMGozbGRHQmtsM2Zs?=
 =?utf-8?B?cDVNT3BwdExhQ0VXekRKaXl3K1NPU25NVzNiRjZENWhKenhiUmJaVTd3VHZ1?=
 =?utf-8?B?ekdNUDRLVDhRSlN1RklaTHBoc0Jlcm1NbHl1TDZ0cWg2dTVOc3pxTXdXZXc0?=
 =?utf-8?B?c3FGTVBzMFgyRTNDTUFrZVE4VzR0eWl2VGNmelB6L01GbFUxbklOclBlQ3pa?=
 =?utf-8?B?VmFXSVpNYThmbGdLT0p5ZGtkMkhVMEtqUzlGek9XVnRESHBreGFKZ3BnME9U?=
 =?utf-8?B?NURlS0YyUlJVQnV0blVkVkV6YngvUzN1MFIzTFhUdG42YTY1MzAwQnd5THpo?=
 =?utf-8?B?Z1U0TEUxNzYyWjZwc1FaeUIvUHk2d1hCbmQzV2lGUTJQL01RczN5ZFBIRUJl?=
 =?utf-8?B?b2grQTRrNGgrN01HUW82Rk1qVFU1RFBBa2lzWXZHQ0haRXU4WmEzUUZlQXo5?=
 =?utf-8?B?VTRZcmtZTDNYbVo0VUtxVG9tM25UVjFzZEF0WXNzOEp1VU9ZVGtOSHJzb2l3?=
 =?utf-8?B?NTlQWjZEQk5JYW5iM3IyNHJ3N0ZWTnBvUWxJNzhLa1hGZGRSc040R2lCWVNV?=
 =?utf-8?B?cmc5TE1JaWwxWHpROGYraVRFcjJLVS90T2dRZERXTXRTN2syRm1XQ05QWVZX?=
 =?utf-8?B?OHpvY2MvekE2Z2VFNkMzUEROMWFlVFVSaXB2TzdCdWFxcm4vdFBDWmxQNVIr?=
 =?utf-8?B?emRaU0FTeGZsWlNGV29uV3hjU3FGTnVqa3VKbUU0ZXptcmM1NlBVMzdaMks1?=
 =?utf-8?B?V3l6Uk9wNUZhUVBPd1JPYnN2emNCSEVPNEVMd2p2TzltdldFOERlZjBoaVpL?=
 =?utf-8?B?eS9wbUU4K3FIejBKZWxBR0p0NklIaFlkeG5ubmgyWEtBMy95MzFOYWJramI5?=
 =?utf-8?B?N3R0eVVzYlhxeXBxZHhPQnkzODNUS2ZZRWJvTE94NXJBaTN0MFlWNitTc3ls?=
 =?utf-8?B?dVYyYTBQYlpBeDdSRVFucVNWcExMUGpsV0gwQVYySlo4QXRQNmEwL3BlbXJ3?=
 =?utf-8?B?c1BON05mSHRrSEFyb004YXRhbnUxWFhubUpaOWR4MUJVU2cxbER1enZhQ0o2?=
 =?utf-8?B?bmh6RlZNaTZNOTZQWUZoWnZzMUVySVZXd1VwOWdRSjJ0MnJzNkJMSWcwcENH?=
 =?utf-8?B?eVk1WkVPK2NVS292Z3VUTWxsODdPZkRGMDFLWW1Ib2xpekpvRWl0SG5kL3pU?=
 =?utf-8?B?bStaajV4RFN3ZXZlbG9YNjRpMktJc1lYZ2hhbytjUTZHak5PQm1TNU9ZRU1r?=
 =?utf-8?B?ZzdCQ0cwNVc0VzAvK3BVKzdDRFI1OFA4ckdKS1BuL08wN0oybHhKaXc0cXAx?=
 =?utf-8?B?aXluK1ZmL295aUlDTmhzWG5obTRMZElmREJBRExNSDNxVUZQNEY0ZS9Ddkcx?=
 =?utf-8?B?c013QUlWTTJTNWhTVXczejJ6dnNESmIrS3dpQ1BlanFKM2VHOHhUTnVFUktL?=
 =?utf-8?B?V1RyYkVWTnNKSG42MzJkbFZYUHVpK0lLZFA0OXYrcVlUZ0FGRjJGZlhiaEE2?=
 =?utf-8?B?SmhQMFBxVGppZ0tnMG1vR2Iwd3RoVm5WSW9OVlorenlPajFnZGNEcE1XUDRW?=
 =?utf-8?B?bnVlVWtiZlhlcTMzclNLUm03aHVzb3o1RXVhMFREMmFmbEplK1E3blJnckwy?=
 =?utf-8?B?ZkdQak5yV3BiZ1B4bTcrRmNUdkxPeGFOaEthZFVVRiswS29URmFMTHIydGpL?=
 =?utf-8?B?dkNXTVR2Q3dLMzRDbit3NytwTWtrMGhDR0g4MnpMaE4rZHRYZU93NWYreDYx?=
 =?utf-8?B?Kyt1Q092KzhmWE9XbWJxRkozVTUxUU5tRC9jZnAzTGl4UVR3c2NoYkZGaUpl?=
 =?utf-8?B?STFjclpja1NMVGtQMmMzTmdEZ296RDA1RXZlRzJwaTRoZVc0VlRaTGZzMFdY?=
 =?utf-8?B?MUdCL29qQVphQWh0STY3Um9kQ2Vuam9ncjA0OWhtZlVpSU44ZTd1QT09?=
X-OriginatorOrg: cherry.de
X-MS-Exchange-CrossTenant-Network-Message-Id: 7120e7d5-16e3-4217-1d88-08df5a9a025d
X-MS-Exchange-CrossTenant-AuthSource: PA3PR04MB11153.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 10:56:02.2886 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 5e0e1b52-21b5-4e7b-83bb-514ec460677e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: rkAQfyC6M397GVAJPtFFjZZ/lbC4O1ssza3YfLyC9tn1oMpLYska1auGeYOP9jUArWVFGJWOQY1bDrZtl2z+3WDOidVW15l1/Jt3KRxMrEU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU2PR04MB8808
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
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Guillaume,

On 12/14/26 8:48 PM, Guillaume La Roque wrote:
> buildman only needs the hash and subject of each commit, but runs
> patman's commit parser to get them. Ask git for '%H %s' instead, so
> that buildman no longer needs tools/patman or patch-manager.
> 

Can you please reorder patch 2 before this one here, I was about to 
complain that we are missing tests for patch 2, but code from patch 2 
will be exercised here and it makes it easier to see the relation if 
they are close to one another in the series (and in the git history).

> Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
> ---
>   tools/buildman/control.py     |  91 +++++++++++++++++------------
>   tools/buildman/func_test.py   | 130 +++++-------------------------------------
>   tools/buildman/pyproject.toml |   3 +-
>   tools/buildman/test.py        | 111 ++++++++++++++++++++++++++++++++++--
>   4 files changed, 175 insertions(+), 160 deletions(-)
> 
> diff --git a/tools/buildman/control.py b/tools/buildman/control.py
> index d8f64833c496..aa4740f93828 100644
> --- a/tools/buildman/control.py
> +++ b/tools/buildman/control.py
> @@ -7,6 +7,7 @@
>   This holds the main control logic for buildman, when not running tests.
>   """
>   
> +from dataclasses import dataclass
>   import getpass
>   import multiprocessing
>   import os
> @@ -20,7 +21,6 @@ from buildman import bsettings
>   from buildman import cfgutil
>   from buildman import toolchain
>   from buildman.builder import Builder
> -from patman import patchstream
>   from u_boot_pylib import command
>   from u_boot_pylib import gitutil
>   from u_boot_pylib import terminal
> @@ -86,13 +86,49 @@ def get_action_summary(is_summary, commit_count, selected, threads, jobs):
>               f'{jobs} job{get_plural(jobs)} per thread)')
>       return msg
>   
> +
> +@dataclass
> +class Commit:
> +    """A commit to be built
> +
> +    Attributes:
> +        hash (str): Full commit hash
> +        subject (str): Subject line of the commit
> +        sequence (int): Position of the commit in the list, starting from 0
> +    """
> +    hash: str
> +    subject: str
> +    sequence: int
> +
> +
> +def get_commits(branch, count, git_dir):
> +    """Get the commits to build, oldest first
> +
> +    Args:
> +        branch (str): Name of branch or range to list commits from
> +        count (int): Maximum number of commits to list
> +        git_dir (str): Git directory to use, e.g. './.git'
> +
> +    Returns:
> +        list of Commit: Commits to build
> +    """
> +    cmd = gitutil.log_cmd(branch, git_dir=git_dir, reverse=True, count=count,
> +                          fmt='%H %s')
> +    stdout = command.output(*cmd)
> +    commits = []
> +    for seq, line in enumerate(stdout.splitlines()):
> +        commit_hash, _, subject = line.partition(' ')
> +        commits.append(Commit(commit_hash, subject, seq))
> +    return commits
> +
> +
>   # pylint: disable=R0913
> -def show_actions(series, why_selected, boards_selected, output_dir,
> +def show_actions(commits, why_selected, boards_selected, output_dir,
>                    board_warnings, step, threads, jobs, verbose):
>       """Display a list of actions that we would take, if not a dry run.
>   
>       Args:
> -        series: Series object
> +        commits (list of Commit): Commits to build, or None if none
>           why_selected: Dictionary where each key is a buildman argument
>                   provided by the user, and the value is the list of boards
>                   brought in by that argument. For example, 'arm' might bring
> @@ -110,16 +146,11 @@ def show_actions(series, why_selected, boards_selected, output_dir,
>       col = terminal.Color()
>       print('Dry run, so not doing much. But I would do this:')
>       print()
> -    if series:
> -        commits = series.commits
> -    else:
> -        commits = None
>       print(get_action_summary(False, count_build_commits(commits, step),
>                                boards_selected, threads, jobs))
>       print(f'Build directory: {output_dir}')
>       if commits:
> -        for upto in range(0, len(series.commits), step):
> -            commit = series.commits[upto]
> +        for commit in commits[::step]:
>               print('   ', col.build(col.YELLOW, commit.hash[:8], bright=False), end=' ')
>               print(commit.subject)
>       print()
> @@ -249,9 +280,6 @@ def count_commits(branch, count, col, git_dir):
>   def determine_series(selected, col, git_dir, count, branch, work_in_output):
>       """Determine the series which is to be built, if any
>   
> -    If there is a series, the commits in that series are numbered by setting
> -    their sequence value (starting from 0). This is used by tests.
> -
>       Args:
>           selected (list of Board): List of Board objects that are marked
>               selected
> @@ -262,12 +290,7 @@ def determine_series(selected, col, git_dir, count, branch, work_in_output):
>           work_in_output (bool): True to work in the output directory
>   
>       Returns:
> -        Series: Series to build, or None for none
> -
> -    Conflicting tags are not a problem for buildman, since it does not use
> -    them. For example, Series-version is not useful for buildman. On the
> -    other hand conflicting tags will cause an error. So allow later tags
> -    to overwrite earlier ones by setting allow_overwrite=True
> +        list of Commit: Commits to build, or None for none
>       """
>   
>       # Work out how many commits to build. We want to build everything on the
> @@ -283,15 +306,8 @@ def determine_series(selected, col, git_dir, count, branch, work_in_output):
>                                  '-w can only be used with a single commit'))
>   
>       if branch:
> -        series = patchstream.get_metadata_for_list(branch,
> -                git_dir, count, series=None, allow_overwrite=True)
> -
> -        # Number the commits for test purposes
> -        for i, commit in enumerate(series.commits):
> -            commit.sequence = i
> -    else:
> -        series = None
> -    return series
> +        return get_commits(branch, count, git_dir)
> +    return None
>   
>   
>   def do_fetch_arch(toolchains, col, fetch_arch):
> @@ -446,17 +462,17 @@ def determine_boards(brds, args, col, opt_boards, exclude_list):
>       return selected, why_selected, board_warnings
>   
>   
> -def adjust_args(args, series, selected):
> +def adjust_args(args, commits, selected):
>       """Adjust arguments according to various constraints
>   
>       Updates verbose, show_errors, threads, jobs and step
>   
>       Args:
>           args (Namespace): Namespace object to adjust
> -        series (Series): Series being built / summarised
> +        commits (list of Commit): Commits being built / summarised
>           selected (list of Board): List of Board objects that are marked
>       """
> -    if not series and not args.dry_run:
> +    if not commits and not args.dry_run:
>           args.verbose = True
>           if not args.summary:
>               args.show_errors = True
> @@ -470,7 +486,7 @@ def adjust_args(args, series, selected):
>                   len(selected) - 1) // len(selected))
>   
>       if not args.step:
> -        args.step = len(series.commits) - 1
> +        args.step = len(commits) - 1
>   
>       # We can't show function sizes without board details at present
>       if args.show_bloat:
> @@ -753,15 +769,15 @@ def do_buildman(args, toolchains=None, make_func=None, brds=None,
>           show_arch(brds)
>           return 0
>   
> -    series = determine_series(selected, col, git_dir, args.count,
> -                              args.branch, args.work_in_output)
> +    commits = determine_series(selected, col, git_dir, args.count,
> +                               args.branch, args.work_in_output)
>   
> -    adjust_args(args, series, selected)
> +    adjust_args(args, commits, selected)
>   
>       # For a dry run, just show our actions as a sanity check
>       if args.dry_run:
> -        show_actions(series, why_selected, selected, output_dir, board_warnings,
> -                     args.step, args.threads, args.jobs,
> +        show_actions(commits, why_selected, selected, output_dir,
> +                     board_warnings, args.step, args.threads, args.jobs,
>                        args.verbose)
>           return 0
>   
> @@ -800,5 +816,4 @@ def do_buildman(args, toolchains=None, make_func=None, brds=None,
>       if args.process_limit:
>           wait_for_process_limit(args.process_limit)
>   
> -    return run_builder(builder, series.commits if series else None,
> -                       brds.get_selected_dict(), args)
> +    return run_builder(builder, commits, brds.get_selected_dict(), args)
> diff --git a/tools/buildman/func_test.py b/tools/buildman/func_test.py
> index b369002d4c3b..83929bab4a56 100644
> --- a/tools/buildman/func_test.py
> +++ b/tools/buildman/func_test.py
> @@ -56,117 +56,14 @@ f2ccf03 patman: Correct unit tests to run correctly
>   d073747 patman: Support the 'reverse' option for 'git log
>   """
>   
> -commit_log = ["""commit 7f6b8315d18f683c5181d0c3694818c1b2a20dcd
> -Author: Masahiro Yamada <yamada.m@jp.panasonic.com>
> -Date:   Fri Aug 22 19:12:41 2014 +0900
> -
> -    buildman: refactor help message
> -
> -    "buildman [options]" is displayed by default.
> -
> -    Append the rest of help messages to parser.usage
> -    instead of replacing it.
> -
> -    Besides, "-b <branch>" is not mandatory since commit fea5858e.
> -    Drop it from the usage.
> -
> -    Signed-off-by: Masahiro Yamada <yamada.m@jp.panasonic.com>
> -""",
> -"""commit d0737479be6baf4db5e2cdbee123e96bc5ed0ba8
> -Author: Simon Glass <sjg@chromium.org>
> -Date:   Thu Aug 14 16:48:25 2014 -0600
> -
> -    patman: Support the 'reverse' option for 'git log'
> -
> -    This option is currently not supported, but needs to be, for buildman to
> -    operate as expected.
> -
> -    Series-changes: 7
> -    - Add new patch to fix the 'reverse' bug
> -
> -    Series-version: 8
> -
> -    Change-Id: I79078f792e8b390b8a1272a8023537821d45feda
> -    Reported-by: York Sun <yorksun@freescale.com>
> -    Signed-off-by: Simon Glass <sjg@chromium.org>
> -
> -""",
> -"""commit 1d097f9ab487c5019152fd47bda126839f3bf9fc
> -Author: Simon Glass <sjg@chromium.org>
> -Date:   Sat Aug 9 11:44:32 2014 -0600
> -
> -    patman: Fix indentation in terminal.py
> -
> -    This code came from a different project with 2-character indentation. Fix
> -    it for U-Boot.
> -
> -    Series-changes: 6
> -    - Add new patch to fix indentation in teminal.py
> -
> -    Change-Id: I5a74d2ebbb3cc12a665f5c725064009ac96e8a34
> -    Signed-off-by: Simon Glass <sjg@chromium.org>
> -
> -""",
> -"""commit f2ccf03869d1e152c836515a3ceb83cdfe04a105
> -Author: Simon Glass <sjg@chromium.org>
> -Date:   Sat Aug 9 11:08:24 2014 -0600
> -
> -    patman: Correct unit tests to run correctly
> -
> -    It seems that doctest behaves differently now, and some of the unit tests
> -    do not run. Adjust the tests to work correctly.
> -
> -     ./tools/patman/patman --test
> -    <unittest.result.TestResult run=10 errors=0 failures=0>
> -
> -    Series-changes: 6
> -    - Add new patch to fix patman unit tests
> -
> -    Change-Id: I3d2ca588f4933e1f9d6b1665a00e4ae58269ff3b
> -
> -""",
> -"""commit db6e6f2f9331c5a37647d6668768d4a40b8b0d1c
> -Author: Simon Glass <sjg@chromium.org>
> -Date:   Sat Aug 9 12:06:02 2014 -0600
> -
> -    patman: Remove the -a option
> -
> -    It seems that this is no longer needed, since checkpatch.pl will catch
> -    whitespace problems in patches. Also the option is not widely used, so
> -    it seems safe to just remove it.
> -
> -    Series-changes: 6
> -    - Add new patch to remove patman's -a option
> -
> -    Suggested-by: Masahiro Yamada <yamada.m@jp.panasonic.com>
> -    Change-Id: I5821a1c75154e532c46513486ca40b808de7e2cc
> -
> -""",
> -"""commit 39403bb4f838153028a6f21ca30bf100f3791133
> -Author: Simon Glass <sjg@chromium.org>
> -Date:   Thu Aug 14 21:50:52 2014 -0600
> -
> -    patman: Use --no-pager' to stop git from forking a pager
> -
> -""",
> -"""commit 4aca821e27e97925c039e69fd37375b09c6f129c
> -Author: Simon Glass <sjg@chromium.org>
> -Date:   Fri Aug 22 15:57:39 2014 -0600
> -
> -    patman: Avoid changing the order of tags
> -
> -    patman collects tags that it sees in the commit and places them nicely
> -    sorted at the end of the patch. However, this is not really necessary and
> -    in fact is apparently not desirable.
> -
> -    Series-changes: 9
> -    - Add new patch to avoid changing the order of tags
> -
> -    Series-version: 9
> -
> -    Suggested-by: Masahiro Yamada <yamada.m@jp.panasonic.com>
> -    Change-Id: Ib1518588c1a189ad5c3198aae76f8654aed8d0db
> -"""]
> +commit_log = """7f6b8315d18f683c5181d0c3694818c1b2a20dcd buildman: refactor help message
> +d0737479be6baf4db5e2cdbee123e96bc5ed0ba8 patman: Support the 'reverse' option for 'git log'
> +1d097f9ab487c5019152fd47bda126839f3bf9fc patman: Fix indentation in terminal.py
> +f2ccf03869d1e152c836515a3ceb83cdfe04a105 patman: Correct unit tests to run correctly
> +db6e6f2f9331c5a37647d6668768d4a40b8b0d1c patman: Remove the -a option
> +39403bb4f838153028a6f21ca30bf100f3791133 patman: Use --no-pager' to stop git from forking a pager
> +4aca821e27e97925c039e69fd37375b09c6f129c patman: Avoid changing the order of tags
> +"""
>   
>   TEST_BRANCH = '__testbranch'
>   
> @@ -301,12 +198,13 @@ class TestFunctional(unittest.TestCase):
>               return command.CommandResult(return_code=0)
>           elif args[-1] == 'upstream/master..%s' % self._test_branch:
>               return command.CommandResult(return_code=0, stdout=commit_shortlog)
> -        elif args[:4] == ['--no-color', '--no-show-signature', '--no-decorate',
> -                          '--reverse']:
> -            if args[-1] == self._test_branch:
> -                count = int(args[4][2:])
> +        elif '--format=%H %s' in args:
> +            if self._test_branch in args:
> +                count = [int(arg[2:]) for arg in args
> +                         if arg[:2] == '-n' and arg[2:].isdigit()][0]
> +                lines = commit_log.splitlines(keepends=True)
>                   return command.CommandResult(return_code=0,
> -                                            stdout=''.join(commit_log[:count]))
> +                                             stdout=''.join(lines[:count]))
>   
>           # Not handled, so abort
>           print('git log', args)
> diff --git a/tools/buildman/pyproject.toml b/tools/buildman/pyproject.toml
> index 8a27bbaf1672..820d6a4dfe7a 100644
> --- a/tools/buildman/pyproject.toml
> +++ b/tools/buildman/pyproject.toml
> @@ -10,8 +10,7 @@ authors = [
>   ]
>   dependencies = [
>       "filelock >= 3.0.12",
> -    "u_boot_pylib >= 0.0.6",
> -    "patch-manager >= 0.0.6"
> +    "u_boot_pylib >= 0.0.6"

issue: technically correct, but range not tight enough

And here we have a big issue. u_boot_pylib 0.0.6 doesn't actually 
contain the needed feature (fmt argument in log_cmd()), so we need a 
bump. Now, the issue is that u-boot-pylib on PyPI is controlled by 
Simon, and has seen two releases since 0.0.6. So this here is a blocker 
for this series. We either need to start contributing to 
https://github.com/deinde-dev/u-boot-pylib and remove code from (or 
vendor to) U-Boot or need to split and have our own package. If we go 
for the latter, we probably want a U-Boot project PyPI organization 
(c.f. https://pypi.org/organizations/).

Cheers,
Quentin

>   ]
>   description = "Buildman build tool for U-Boot"
>   readme = "README.rst"
> diff --git a/tools/buildman/test.py b/tools/buildman/test.py
> index 7ee9496ffb36..65ee7320b775 100644
> --- a/tools/buildman/test.py
> +++ b/tools/buildman/test.py
> @@ -18,8 +18,8 @@ from buildman import builder
>   from buildman import cfgutil
>   from buildman import control
>   from buildman import toolchain
> -from patman import commit
>   from u_boot_pylib import command
> +from u_boot_pylib import gitutil
>   from u_boot_pylib import terminal
>   from u_boot_pylib import test_util
>   from u_boot_pylib import tools
> @@ -143,13 +143,11 @@ class TestBuild(unittest.TestCase):
>           self.commits = []
>           sequence = 0
>           for commit_info in commits:
> -            comm = commit.Commit(commit_info[0])
> -            comm.subject = commit_info[1]
> +            comm = control.Commit(commit_info[0], commit_info[1], sequence)
>               comm.return_code = commit_info[2]
>               comm.error_list = commit_info[3]
>               if sequence < 6:
>                    comm.error_list += [migration]
> -            comm.sequence = sequence
>               sequence += 1
>               self.commits.append(comm)
>   
> @@ -178,6 +176,7 @@ class TestBuild(unittest.TestCase):
>           self.base_dir = tempfile.mkdtemp()
>           if not os.path.isdir(self.base_dir):
>               os.mkdir(self.base_dir)
> +        self.repo = os.path.join(self.base_dir, 'repo')
>   
>           self.cur_time = 0
>           self.valid_pids = []
> @@ -1081,6 +1080,110 @@ class TestBuild(unittest.TestCase):
>           self.assertEqual('', next(lines))
>           self.assertEqual('##done', next(lines))
>   
> +    def _git(self, *args):
> +        """Run git in the test repository
> +
> +        Args:
> +            args (list of str): Arguments to pass to git
> +
> +        Returns:
> +            str: Output from git
> +        """
> +        return command.output('git', '-C', self.repo, '-c', 'user.name=Test',
> +                              '-c', 'user.email=test@example.com',
> +                              '-c', 'commit.gpgsign=false', *args)
> +
> +    def _make_repo(self, subjects):
> +        """Create a git repository with one empty commit per subject
> +
> +        Args:
> +            subjects (list of str): Subject of each commit, oldest first
> +
> +        Returns:
> +            str: Path to the .git directory
> +        """
> +        command.output('git', 'init', '-q', self.repo)
> +        for subject in subjects:
> +            self._git('commit', '-q', '--allow-empty', '--allow-empty-message',
> +                      '-m', subject)
> +        return os.path.join(self.repo, '.git')
> +
> +    def _check_commits(self, got, revs, subjects):
> +        """Check a list of commits against the expected revisions
> +
> +        Args:
> +            got (list of control.Commit): Commits to check
> +            revs (list of str): Expected revisions, oldest first
> +            subjects (list of str): Expected subjects, oldest first
> +        """
> +        self.assertEqual(len(revs), len(got))
> +        for seq, (comm, rev, subject) in enumerate(zip(got, revs, subjects)):
> +            self.assertEqual(self._git('rev-parse', rev).strip(), comm.hash)
> +            self.assertEqual(subject, comm.subject)
> +            self.assertEqual(seq, comm.sequence)
> +
> +    def testGetCommits(self):
> +        """Test listing commits, oldest first and limited by the count"""
> +        subjects = ['first', 'second',
> +                    "third: 'quotes' & double  spaces, ünicode"]
> +        git_dir = self._make_repo(subjects)
> +        self._check_commits(control.get_commits('HEAD', 2, git_dir),
> +                            ['HEAD~', 'HEAD'], subjects[1:])
> +        self._check_commits(control.get_commits('HEAD', 5, git_dir),
> +                            ['HEAD~2', 'HEAD~', 'HEAD'], subjects)
> +
> +    def testGetCommitsEmptySubject(self):
> +        """Test listing a commit with an empty commit message"""
> +        git_dir = self._make_repo(['first', ''])
> +        self._check_commits(control.get_commits('HEAD', 2, git_dir),
> +                            ['HEAD~', 'HEAD'], ['first', ''])
> +
> +    def testGetCommitsBranchLikeDir(self):
> +        """Test listing a branch with the same name as a directory"""
> +        git_dir = self._make_repo(['first'])
> +        os.mkdir(os.path.join(self.repo, 'test'))
> +        tools.write_file(os.path.join(self.repo, 'test', 'file'), b'')
> +        self._git('add', 'test')
> +        self._git('commit', '-q', '-m', 'add test dir')
> +        self._git('branch', 'test')
> +
> +        # git resolves paths relative to the current directory
> +        cwd = os.getcwd()
> +        os.chdir(self.repo)
> +        try:
> +            got = control.get_commits('test', 1, git_dir)
> +        finally:
> +            os.chdir(cwd)
> +        self._check_commits(got, ['test'], ['add test dir'])
> +
> +    def testGetCommitsShowSignature(self):
> +        """Test that log.showSignature does not affect the list or count"""
> +        git_dir = self._make_repo(['first'])
> +        tree = self._git('rev-parse', 'HEAD^{tree}').strip()
> +        parent = self._git('rev-parse', 'HEAD').strip()
> +
> +        # A bogus signature is enough to make git run gpg and print its output
> +        fname = os.path.join(self.base_dir, 'signed')
> +        tools.write_file(fname, (
> +            f'tree {tree}\n'
> +            f'parent {parent}\n'
> +            'author Test <test@example.com> 0 +0000\n'
> +            'committer Test <test@example.com> 0 +0000\n'
> +            'gpgsig -----BEGIN PGP SIGNATURE-----\n'
> +            ' \n'
> +            ' iQEzBAABCAAdFiEE\n'
> +            ' -----END PGP SIGNATURE-----\n'
> +            '\n'
> +            'signed commit\n').encode('utf-8'))
> +        signed = self._git('hash-object', '-t', 'commit', '-w', fname).strip()
> +        self._git('update-ref', 'HEAD', signed)
> +        self._git('config', 'log.showSignature', 'true')
> +
> +        self._check_commits(control.get_commits('HEAD', 2, git_dir),
> +                            ['HEAD~', 'HEAD'], ['first', 'signed commit'])
> +        self.assertEqual((1, None),
> +                         gitutil.count_commits_in_range(git_dir, 'HEAD~..HEAD'))
> +
>   
>   if __name__ == "__main__":
>       unittest.main()
> 

