Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE837606A32F
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 15:16:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=kl1TuPTP;
	dkim=pass (2048-bit key, unprotected) header.d=iopsys.eu header.i=@iopsys.eu header.a=rsa-sha256 header.s=selector1 header.b=e+i6qBol
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4F1966066A;
	Sat, 19 Dec 2026 15:16:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RbtBhAbPOxTv; Sat, 19 Dec 2026 15:15:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9868F60664
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797693359;
	b=jxP+ePfwMTVyO9klMARmkOsfgpi42PWaOV674/YDhLSTo4Nm7vFt8PJDigokIl7iierC
	 FPjOhndRL0mtDk6MdAM68T7WH2Q65kwIRwagr3u90pcW9zwMDJ/p4hqMU6xhWleMwcHh4
	 KUjNhYpEJEKTWgJx043g3606M+l+Zm/Z5Tac4XuoiTxvGKLmQHxZQorCk+EhBnfd+fbCd
	 Ox5ZXlTLODXEUmgSf1G6hRv6VMjC0XpdhzDBxdF1qcJMqRTBUQZ9KCvh9KmTPHXEk3Tge
	 O6kDt8Bm4Ca62BzF+t9UCBiMcXGnfoKS3eClZb73/zD6PNNZscux9TB6tZB1AWINCWg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797693359;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:Message-ID:Date:User-Agent:Subject:
	 To:References:From:Content-Language:In-Reply-To:Content-Type:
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
	bh=EZPs9h3NCv7eRJDmx0WT0fO9jc/5HKuGJjgDO9oFeJg=;
	b=li+aCnzkrOv9wqI2hLZarBpDldSSSZspg7VTOGPnN46demiSnIlb+S/otkMUxFQUQMD1
	 ZcJLI8VTYU+8obILSc1i52w9CvV+ACOCwwKVEkGcozPxIXT9asAwTefT7ihAOOHEPxjZc
	 7fzHVNojYff66TfZmDOu5JIequ6GoubA5QZ0VM/uaPJ9lxF6679OMSCWNNo5MAGCVsq4M
	 j4Lf/CksjP2qLWPYEn0v6kcB+sbtmx2BhjuKcKWKqnzyN/UNsd0xg7VsAbS+jsQC/zqYa
	 krP8mrdAAp8fqBrKBKNt6Mgv82bRmO8Uf6WZy1T1hUWJ5omScPFLkcxY4E3jxwGg8Rg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=iopsys.eu;
	dkim=pass header.d=iopsys.eu header.i=@iopsys.eu header.a=rsa-sha256 header.s=selector1 header.b=e+i6qBol;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797693359;
	bh=EZPs9h3NCv7eRJDmx0WT0fO9jc/5HKuGJjgDO9oFeJg=;
	h=Date:Subject:To:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=kl1TuPTP7AysJO7Tr0ptHlXjuTvPoRUo+mB7JKF2wbGjuFsnKFv/9eti0c3uVss2J
	 LFk6xRruvpC7U/InPa+jqePXcMHGK0ldhMltQRw+W537g3zkAovktV8fR/cA9Tn5o7
	 8jYurO6Vdp1p1/sxID+lGJZhNI3InGelaHLyrOlAg6TuqjfVTrbOj9GyC7YhMNHGTn
	 2BcJcb9c8lDc0hLZU6LkcxAqCXwrHzzmHOsKi9XfYTFMpEH1lLXfQXxw7wFRTjWFSj
	 scx17nX/kRnHfUN2Ty9ToeRGPSFYu62tfjBZJnPkVB2R6gRwtHRdvt+tbURGhWNupi
	 R8CimQ+nFc24Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9868F60664;
	Sat, 19 Dec 2026 15:15:59 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id C79531A6
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 15:15:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id B97A960664
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 15:15:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3l_mpBVbrxKb for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 15:15:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 0DF2960662
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c201::1"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c201::1;
 helo=am0pr83cu005.outbound.protection.outlook.com;
 envelope-from=mikhail.kshevetskiy@genexis.eu; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=iopsys.eu
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=iopsys.eu header.i=@iopsys.eu header.a=rsa-sha256
 header.s=selector1 header.b=e+i6qBol
Received: from AM0PR83CU005.outbound.protection.outlook.com
 (mail-westeuropeazlp170100001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c201::1])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 0DF2960662
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 15:15:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=iopsys.eu; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=EZPs9h3NCv7eRJDmx0WT0fO9jc/5HKuGJjgDO9oFeJg=;
 b=e+i6qBolBFe7GH1j27ASFbKSZ2q5qo5jxd3YlxQz23l9heAJ1WKK9vIY88qrmuQeMDExMZ5e+hlwgjWibnhQ8pCJ6YhvgXmD+O38JBiRjcWpnAcI5JSH8ocNEKAGEzX9mSYR3si45V2cd8f9w4zRi3t48K+At7ObZ6KDKWDbsxdG8ZRN9oAnyaCbt0oOtjiLdDQTyxgn+CKnKDF5w5Had5Un65iuEKlerd+cMwRgN34yZT9hIInZIymYnoPO8urvtnfiWEMJVwwfJ+D3rUdaI4cC/em6cBu0ebp/upllqdGKwrpSYOLLBuc1fzfRHPa1DVU72KzSXF+DZ8PapVD4Pg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=iopsys.eu;
Received: from DU2PR08MB10037.eurprd08.prod.outlook.com (2603:10a6:10:49a::20)
 by VI3PR08MB011133.eurprd08.prod.outlook.com with HTTP via P2P;
 Sat, 19 Dec 2026 15:15:49 +0000
Received: from DU2PR08MB10037.eurprd08.prod.outlook.com
 ([fe80::3c7:6d2e:8afe:e4dc]) by DU2PR08MB10037.eurprd08.prod.outlook.com
 ([fe80::3c7:6d2e:8afe:e4dc%3]) with mapi id 15.21.0709.015; Sat, 19 Dec 2026
 15:15:48 +0000
Message-ID: <424763e9-e70f-4cc4-ba9d-5c5b9b678456@iopsys.eu>
Date: Sat, 19 Dec 2026 18:15:47 +0300
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/4] arm: airoha: an7583: dts and defconfig fixes
To: Tom Rini <trini@konsulko.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 hristian Marangi <ansuelsmth@gmail.com>, u-boot@lists.u-boot-project.org
References: <20261208090012.3602409-1-mikhail.kshevetskiy@iopsys.eu>
 <179769183544.2134190.6265583701798192101.b4-ty@konsulko.com>
From: Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>
Content-Language: en-US, ru-RU
In-Reply-To: <179769183544.2134190.6265583701798192101.b4-ty@konsulko.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: AM0PR10CA0146.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:208:14b::18) To DU2PR08MB10037.eurprd08.prod.outlook.com
 (2603:10a6:10:49a::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: DU2PR08MB10037:EE_|VI3PR08MB011133:EE_
X-MS-PublicTrafficType: Email
client-request-id: 87d46229-e45f-40e8-bb8b-b58cdd923710
request-id: fe986847-163a-42d9-58e2-08df5de2f65a
X-MS-Office365-Filtering-Correlation-Id: fe986847-163a-42d9-58e2-08df5de2f65a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|376014|23010399003|18002099003|22082099003|10067099003|261028144727099003|261022105027099003|261026140227099003|261021135927099003|56012099006|11063799006|4143699003|261009223027099003;
X-Microsoft-Antispam-Message-Info: t+GM7UNf4ST/NuJsxN2Umax1Ctyvv/LauCyvuFFc4xKYRG2vsJ+lVDX/j//AS6lyAvECPVPIyDAuDUJfCE35NU9m0STfWnajfrRn84owGVt27K98TbBIP+EHb7IyNxBOvD+ZU9RRpueHD/bwJDuJUQgHsnoEg1PtkBeb2xig2b4o6fhhoU0RPoPhmnJ90fw2I6sh1/NtfVGvXmkoTPq8ojQQYiPAH1icPza1cuTilCeH4wERSny+vcse0m0IolYl5FLk0qZOcgyo7ib8UVzfT0dpZ7eWagnRlteYzDkuZq/SxOF4TMymQHa15EmL6VOWp7o+V8fKkXZFCcPO8jwnQAMogm9Oj1dBcC6XQd/6dp9XGXf5yUJwJ0z5pUnuOMUpRP9MzJrv6gWV/xG+4rvYbWEK/7Uf0/NDOWd64/YrSZ88xMQg6uo2R43E4nd+z8S41GFwqd1kAPkIPFg5nvkJZFoUMvP0OeXIBPMND05J3/O3v9JIAlZZJVDm5oqfEXSRUDMIvl7i+5u3PMtEO+is6sUmMjL9kNVPFscLoI4A80yXj6DwpcleXHA6CzlKIYZM6npWLoYoT9OQVgVsVXPfq4OuoRUzvje7NJUIUmItKso3Qq48CAFGHx5CubffrAZN3Zkn/QazNfTB95r/66xgckMbz/jZqBbY7yfu2xlbKYw=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(18002099003)(22082099003)(10067099003)(261028144727099003)(261022105027099003)(261026140227099003)(261021135927099003)(56012099006)(11063799006)(4143699003)(261009223027099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?azBoS2V4dVJyUkZGWmJSRmtUaEwzT01WMlVRbnhIcVVOa3lLWUxqdlBCdVBt?=
 =?utf-8?B?WXVFU0J1QllmeHEzWElNWFE3cyt0R0ttSEVsQjNXUEpxNS9xUy9RM1RmMkxP?=
 =?utf-8?B?TWVLeXJ4Z1JSRVd1MWZ1OWVOY3oxc0xUSlhOVzNOb3QxOFdxT1VlOXprcURi?=
 =?utf-8?B?VWp0NFZvMXJOWnNqWXBBOXYwOGppRWtqTHpQM1RPNThrdmQwTFBhcVNWOHNq?=
 =?utf-8?B?UGF0TmpmUlY3VHRSWGxXYk96SC9EOTV2T1pLZGdGeDB5TW9na2tCaEgvdUZq?=
 =?utf-8?B?bHN2cGdnNm9oVHRTbjhXMGs5dlVoR1JXNm9tWjFkMUp1VTlXSEgrRjg3TUhu?=
 =?utf-8?B?ZzVmUFkzSXE2QmViWkgzWXpwN1BwTmE3aEg2aGl3Z3pmaWVvcXBsWDUzZ2VC?=
 =?utf-8?B?WnNPU2NCRWFZZHdla0lnNjVPVmw3SS85RG1uUllJQ0hsRGs5UlZjSE9haGpk?=
 =?utf-8?B?VGxyd1BDbm9UVTZQRW40empkTGtaZW1FWG5FOXhYOTVPTlQ3cUhQQUQvayti?=
 =?utf-8?B?OVIwMUoyOXIvYkFtL01ITUpoQVhyZGRVYVMwdFVXU2IxZmtuaVV0TDF5M1hi?=
 =?utf-8?B?aFJEQ2o2akVhYStJMUVxL054TCsxMmt0eFZMNFk5WmcxUnhhSGtnK0R5MXQ2?=
 =?utf-8?B?Z3poY3JpbVd2VWRRbUtFUjRWalBQY25aSm9nMWNvK2FTOVJYMjJzUzdFcUJM?=
 =?utf-8?B?WlNGMjRQNU5FQWhoNXZrMzRaMk5ZRkYvaGVBci9kN2cvVm5UWDVzQUhUNDVj?=
 =?utf-8?B?bDNOblV0YkQzS3VZbU5ySjFMZTRiQm9iM3loZzJEUnM4a2p0TUlmeHhGWDZE?=
 =?utf-8?B?eCtuaHdjOWRmbjlqUFpJS1hUUUFyWk91S2NDSVFZM0ZGVHQ5WVlwaEN2L0dx?=
 =?utf-8?B?Q2hSeCtZRXYrcUMwdi9TUzRkVEphTnlhUlRsTWt0UnNxRmRranlhVjZhMFFs?=
 =?utf-8?B?WkJDcExhMFhNTnRVSUhMaGlMY1lvN1VaN0M4cHBwNkd3dlhTTmU3ZGIxUFVS?=
 =?utf-8?B?dXpIcEl5V3JrN2N0RmlKRDN0Sk5VN0dyblhPV3FmT3J5OE5lTFpkQTIxeDdW?=
 =?utf-8?B?ZmxRby8wVDg2ZmxXajlhZ09jaE9uRU5BYU04a0syaDdzZklaRm9IYjRxaW10?=
 =?utf-8?B?K08vc0diSVA3QStiOVk3LzcyT3k5VUFOVXpvVzczSTFxcTFINERaeWlSZzg1?=
 =?utf-8?B?WFRtcEZzTE5tWHpzTnlBZ3A2RUxVbjRBRDVuVVR6elUyVTF1M09QT28rS0xz?=
 =?utf-8?B?Rnd4T1VNRVI0eGQxQWRxcDRncVpyV05LZktscC95SjU1VGt1aEFUeEphd0Rq?=
 =?utf-8?B?THRVUU0zQmdEK3dNTTduWFZ4Q1g1VmVhYXhEM3JLNUtHdVVGaEpGdTNZZEZR?=
 =?utf-8?B?SHI1cUlvMUtxTkRNWWJRR0QzQnRIb3hNaWpxd3lsMjVnWkZsMG1remtoWE5n?=
 =?utf-8?B?NFVFTGV4azBXdW4yY0U4UnRLY0VQUjFSa0poTmNiSEg4STU1RFZCN3llRHQx?=
 =?utf-8?B?V3RTT1dnWjYySFFLckhzV0w3UnhSRTJGMjZ6c1ZqOWppY2plMzdWZXc1RjJt?=
 =?utf-8?B?c1ROZUFodWlIUHVMRWhaSGhCZDFLN3hMT1FzcitxRG43SEJqM3FleGlDNWF4?=
 =?utf-8?B?QncwVzFTQmtRT1VuOHRETjRzaGN4N3o0eDZTaG05dWxvN0FhWmVnVW5HRUZJ?=
 =?utf-8?B?aFJJbUdCbWZrN0NPOWg2eDB4VlgvUDlaSzVoV2lCU2RNMklwc0R4SEZHNUJ4?=
 =?utf-8?B?QzZuRm93UStlOHFVWDlzbVYzcEtvZEZuajk3TDFGTHkvbGZYOUhncU1yNVR5?=
 =?utf-8?B?dXhJVFkzanQ0aDlkOS92WXJDeVlFTUk3cXpWNlFMek81MlVsWmJUNFdQNDUx?=
 =?utf-8?B?UjBtYjhKM2E3REo1RVVTZjVPZHlna2NLMUxtbXNITFVBclJaUHZOTnJkVyt0?=
 =?utf-8?B?Q0RlVXRtcWJkVHpMNXIvaUNrNkxZRjdKQk9ROE9wUVlkVWk0dzlnVTBwN0RW?=
 =?utf-8?B?dkFOWVdQZmVBTm9xbVUyTUNaVzR6cHJrREluRXVMeXVUdXdLR3AydkF5MTJM?=
 =?utf-8?B?VmhBOURTb2N2MCtmaSs0d0RqWHkxYmEzd1BYMWZ2K09qUUwxUmNUZHYraHN5?=
 =?utf-8?B?bTdBNjd5TXo0ZjAyKzAzMEdsRE8vL3VBUDJScUNsWDhsV2lHYlc5N2tTbStU?=
 =?utf-8?B?TjJJekJFN3RhMWd1eGxkcVp5dnc5YXpYWjRLMkV6bGZMNmEwcUhJWGc3dml3?=
 =?utf-8?B?SkFkVHFWY2RsbDJyZm40b2RMNW1ES0hjaWQzUTVCdDRRVHNySUVSbHVLUFRv?=
 =?utf-8?B?ZWI4L2txSFZKN0JubEtYMjhvNnpxdUx4TlBVS2hQcStncDU5bmtCMkpFNC9s?=
 =?utf-8?Q?XUPVwjQTG1fYCCw8=3D?=
X-OriginatorOrg: iopsys.eu
X-MS-Exchange-CrossTenant-Network-Message-Id: fe986847-163a-42d9-58e2-08df5de2f65a
X-MS-Exchange-CrossTenant-AuthSource: DU2PR08MB10037.eurprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 19 Dec 2026 15:15:48.9015 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8d891be1-7bce-4216-9a99-bee9de02ba58
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: n2x4I1KtF+plV5JAZ0174x0F9loTw/WYijcg6XtGkTnIl5HErmFnDQhrtfTiBiPTUtMBgMJn4G/kdPrWfEjwlu/dXLBVCUhGGkkcSYqQLBs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI3PR08MB011133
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

> Applied to u-boot/next, thanks!
is it possible apply patches 2 and 3 to u-boot/main or too late for it?
> [1/4] configs: airoha: an7583: enable position independent code
>       commit: 4453b284fc085cc8e2368c0c9e034ca7d2d9e05e
> [2/4] configs: airoha: an7583: disable ENV_IS_IN_MTD to avoid boot panic
>       commit: 1dc8a7a77bc807281cf5edafb7b1d60cf4242ef7
> [3/4] arm: dts: an7583: fix scu node compatible
>       commit: 1a293251b72548c13a9a6ecd71c70aa526677f1e
> [4/4] arm: dts: an7583: pon/eth pcs nodes should be disabled in the common dtsi file
>       commit: cc235603985374249bb43fb455671abaa538fc22
