Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47AA0606A31F
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 10:26:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=WyeVKa0C;
	dkim=pass (1024-bit key, unprotected) header.d=cherry.de header.i=@cherry.de header.a=rsa-sha256 header.s=selector1 header.b=d8ukb7QR
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1ACFC60A9A;
	Tue, 15 Dec 2026 10:26:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jNN8XD9wg236; Tue, 15 Dec 2026 10:26:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 1E196608D6
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797330390;
	b=icP5U8vZyDY0rGQTymObQWYrjh6Iru2sTy5kXgCYWpSothk/tGw6XMdzdsJlxUoL3J5c
	 oeIN8M45bocyl4pXD8RkVGQpenaxcK9mofd+5abezGomyZIOLgSxlWab0ooa+46PXDLrw
	 G9gjRr/2f/kEC5wmN0kLQtTZ50SZzL+VzWNQXpX7SJRLVFjBm5oC9ThS8bjHXW92ov2gn
	 kwLEycpYyyt40qUDrOwGlx/EPPZxFs7loJDAYyTrB0XfKUKWPbP9L7A8Vm1x0qBYlkyKw
	 y0jLiA2bquh6kJUWqTGRt1qZT/vBYq9lPyTw1Itw1XRThrxM/CyVSsRIj8b14ytOdiQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797330390;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:Message-ID:Date:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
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
	bh=LepyATq1PG7Hymdy1S47t+YfkTqnSnugMopYDGnlZxk=;
	b=SSCLeSxhU4sbmJuAzrzlhygdxWBdiQtfaLkqlc+cd+7W87+1Od5vnAcRb7zOFm8ik4gL
	 StcQeF70buDZcN3DLgQaT81EYcN6Jx4csF9VSLrKNZsOb9+G4GEyNj5dkNyHcAvtIc+BC
	 NPMBBAdpmAWCEGAVDbyE1horkc8SJMN5mVY6xc7aPaSRhQ880SkNLI1/zeYtlKs8LTn0Z
	 Mwi8Wet4PU7vmwstzRF127j4Mews7lgYfQGdO9AiNsj3dn/gbNJpT2SPD2/ON0LbWncNk
	 89phVJ6V3yq0dKIHFq8fttGdrlpAJfwPBrULWZDFEzW3ifHtBPxeJP4eLQn6nt5l34w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797330390;
	bh=LepyATq1PG7Hymdy1S47t+YfkTqnSnugMopYDGnlZxk=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=WyeVKa0C8w82dxYBzTFfHP7u67vqILbKNSeV2FKhRLoPfUnRoroi+yaPYhR+r2pyq
	 eKHkg6kLDtWaDIULjAXeI8OE9wm5OqrSNktPHL2x8ubd/QY8hrCHWn+9WNQyaGrrt/
	 F5NXnCrVdHEpEaZXwf1/7ET9ctW1Oc5D5ASPqrycURNVJtUCQ5p7LSCO1/bjBNERYc
	 0+dR03z62JzDX8An+mEgnopC4EVNW/sueeldN+dTJZotn1AXXpsNpf9cl6kEDeyU+d
	 Vt8cM6Gb9o301kA0QSNoZjByWQv4UWqNUL9ta8siZ1tigOYtHZQrFpxvwhnorX56bk
	 vWtP3lZCsutVA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1E196608D6;
	Tue, 15 Dec 2026 10:26:30 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 1A65C25C
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 10:26:28 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 0044180D8B
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 10:26:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Kh-BANVgcI7y for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 10:26:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E233C80D5B
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c201::6"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c201::6;
 helo=am0pr02cu008.outbound.protection.outlook.com;
 envelope-from=quentin.schulz@cherry.de; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=cherry.de
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=cherry.de header.i=@cherry.de header.a=rsa-sha256
 header.s=selector1 header.b=d8ukb7QR
Received: from AM0PR02CU008.outbound.protection.outlook.com
 (mail-westeuropeazlp170130006.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c201::6])
 by smtp1.osuosl.org (Postfix) with ESMTPS id E233C80D5B
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 10:26:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cherry.de; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LepyATq1PG7Hymdy1S47t+YfkTqnSnugMopYDGnlZxk=;
 b=d8ukb7QRq+GVGHSIfxa3uRYMpKHy65pMUjjxhxbOUK/n05IGaC+OSgvUYty6Tub/VIi/W3xBXgg6wgVd0zvKZBBf71mHDFU2CbqMw+DOKTAYufres8Gcsir8ZGIchHW6q6o6lEFHReU9MSxUoqaVXdgG9q+TyOagg0WpMqI0tg8=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=cherry.de;
Received: from PA3PR04MB11153.eurprd04.prod.outlook.com (2603:10a6:102:4ab::7)
 by PA4PR04MB9391.eurprd04.prod.outlook.com with HTTP via P2P;
 Tue, 15 Dec 2026 10:26:17 +0000
Received: from PA3PR04MB11153.eurprd04.prod.outlook.com
 ([fe80::6b02:c0eb:95a4:3c3d]) by PA3PR04MB11153.eurprd04.prod.outlook.com
 ([fe80::6b02:c0eb:95a4:3c3d%5]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 10:26:17 +0000
Message-ID: <5e250989-a214-4d13-9dd3-4dc13262a1fd@cherry.de>
Date: Tue, 15 Dec 2026 11:26:16 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] CI: Dockerfile: Add librsvg2-bin
To: Julien Stephan <jstephan@baylibre.com>, u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>,
 Massimo Pegorer <massimo.pegorer+oss@gmail.com>, Yao Zi <me@ziyao.cc>,
 Jiaxun Yang <jiaxun.yang@flygoat.com>, Greg Malysa <malysagreg@gmail.com>,
 Heinrich Schuchardt <xypron.glpk@gmx.de>
References: <20261215-dockerfile-add-inkscape-v2-1-2fca034f9237@baylibre.com>
Content-Language: en-US
From: Quentin Schulz <quentin.schulz@cherry.de>
In-Reply-To: <20261215-dockerfile-add-inkscape-v2-1-2fca034f9237@baylibre.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
X-ClientProxiedBy: VI1PR06CA0147.eurprd06.prod.outlook.com
 (2603:10a6:803:a0::40) To PA3PR04MB11153.eurprd04.prod.outlook.com
 (2603:10a6:102:4ab::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: PA3PR04MB11153:EE_|PA4PR04MB9391:EE_
X-MS-PublicTrafficType: Email
client-request-id: a2e0d934-1d6f-4b13-8884-65de665b362c
request-id: 588c51e1-00e8-4312-5f17-08df5a95da6b
X-MS-Office365-Filtering-Correlation-Id: 588c51e1-00e8-4312-5f17-08df5a95da6b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|22082099003|18002099003|261022113327099003|261028144727099003|10067099003|261021123027099003|261021133027099003|261021121427099003|261026135527099003|261021135927099003|261026121527099003|261026140227099003|261022075727099003|261026130827099003|261022105027099003|261022115727099003|261009223027099003|261102123227099003|261021130227099003|56012099006|11063799006|3023799007|4133799003;
X-Microsoft-Antispam-Message-Info: tALvqoacl+eoadTLXt3IMEFVkPtHfB5Fb3RE+A5B9GDhGZMpz48Fyqr1LhNF+fOSySlBKIG+GfYYv43L0y3oIkn5KeTW5MzF7Ex52q5ObDClizG9dvsDmIFzOcE5hKiNbP00xCqj77FRKCHuN9fyEHOdc71cwvXEKfzyAT+tSlp95sVOGJdAEw00ul4pc6cTULW7v4tFXRcDY6GTNjhhi5UnBysbEFdgI0oA3hfLg7ucOo17lQbGK9rSLq5Tnd8Fy8QDSrz97P8YM12uRBK6kWoEMaRzcyC+SEjgP9qFnujvD98+9qvLIxtetjgY9AcNrhPc7uQvHZ37pqHgk4bNF/SkJNyLRqziqYqxUhq2BH3AWeEzEohQLTA5tKVmqK30/4B8eD74OgjDh2d0EJniVemjgd2tYWMQkFDtKAY8SCHYyVAejFjuLBFRbo77MJMmMYbfpU41P6OhF1d8wfmkaughb9f3BpWnzy3lVmW9bd1wwOvMLx/ycl5qoAYJuBsDFXQYla6JBz4AGweRjqhr7SrPqT7+sHsKI7mEMlgEcXa6HG9G9XBoQRaxTRM9YyDnHNU5L76zkL4I4g23D/8KiV4jUtJnrROGnoy3u5DSiAqv5N+uow0XWwmN+4gwfSmT
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(22082099003)(18002099003)(261022113327099003)(261028144727099003)(10067099003)(261021123027099003)(261021133027099003)(261021121427099003)(261026135527099003)(261021135927099003)(261026121527099003)(261026140227099003)(261022075727099003)(261026130827099003)(261022105027099003)(261022115727099003)(261009223027099003)(261102123227099003)(261021130227099003)(56012099006)(11063799006)(3023799007)(4133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?TXF2RU9PVERYV3hNSDgxdzFmSk0rZkh4Y3NUTFV2a0psUFJpMUsydzJIRnNJ?=
 =?utf-8?B?Uk1ZSWNqa1l4RFRSaUtRNUErbGZmbFoxNlFDa2NLZ2ZMTWFXQUlhcUQrbUtM?=
 =?utf-8?B?eWdZTGhHTkNDQjZRNzl2UDAwQXhURUtWM1Q2NUliY1dCRDVYOERLeDNOL0Vw?=
 =?utf-8?B?K01xOUFycUZ5T0dkNmVvVDQ3MEM2Z2VzdTFiVnh3YWR5YkFMWUVFOFZhRHhE?=
 =?utf-8?B?N29BbUpHakk1MG92UVRWbHMyUHhZcGhVZkJOeiszUXRVK3NRSmxPY3FRSDBO?=
 =?utf-8?B?MDEraFlrNHVlTkZxNFBBZ3dNTHJhZkhTZVVXb204ZFJPU3ZXbmNIWnRRZVpk?=
 =?utf-8?B?Q1JKMjZxWG0xQjQ5VXRGaHJGYjhmb3V4YWQ0VVRHNzhwYWcwM3BadmtaVFgv?=
 =?utf-8?B?UXJXUUNnTjhRcXFMK01oRmRNRGpkY0x0b1AwRFRQazFWUjlxeFVEMEgwUHV5?=
 =?utf-8?B?S2hOdGljaEdUVWlzdjhPZDVGbzJkR2ZTZXdpa2d0K3kxbS9WZ1lKZ1hZaFFL?=
 =?utf-8?B?SEtRbStrYW5QM01aVE5KRHRBWlhVaWNFQzAvQkhJTHRqNVUzY0UzZElnbTR5?=
 =?utf-8?B?ZDVMZFZRQVRXRkRkRnJxN2dqRGs3dkRxTlJOMHhONEpHUlpYQlFPd0hlajRl?=
 =?utf-8?B?czFySUllQXNrM0dYUFphV2lEUmxOUlBLOUN6UTRoNGJYeVBPNDhWUnFKNXJl?=
 =?utf-8?B?T201NU5CU3hKZ09oTUlkTUJ6R1gzZ0o1dW5yMG55dDlncnI1bGFDSG1ET2xU?=
 =?utf-8?B?cnlCUHRmVldkZmtpMUwyZmoreWFPMG93ZkRZQTZaV0ZiUEw5dnB3aUtUWnht?=
 =?utf-8?B?dGJjMTA2NmloRmZRV1NwU3ZDNEFpdndtR2ZNaWhyUXd3a2FQaStVSldzYjg0?=
 =?utf-8?B?d1IyaERvVkFqa1RxRHMvWldIMG9SdFo4UTZHVkxWdTJQQUVHQ0dwSnVlSmpw?=
 =?utf-8?B?SEd5bGZEMU1lQWFXa2JaUE84b29ZekVxc3ZhZUp6N0cza29PaXZXUnZYVjlX?=
 =?utf-8?B?NTRJTS94cGNoU2cxb0NZMGZUdjF6UGsrS05wcEowTlV3VGtPZVY2YmRJbTlo?=
 =?utf-8?B?OTV3SVdDSnlrZ09EMmkvdlY1OFlNQ1Z6cUdqT3lGVUZ4YWowa01xU0FWdmRT?=
 =?utf-8?B?ZUhmZGd2N0RkZjVpeC9SY1RPY0E4cjF5c2VsTndmanM4UWkvUTNQVFRpZ0tK?=
 =?utf-8?B?dURieDd0alovbHR5dUF1dnpiZUEzSVlBVFp1akF5bi92WnFkRHA0T0RvU1E3?=
 =?utf-8?B?TWxzSytuV0hMeVRlbWNoc2JnUmJkaWE0S3VoZlFET1F1NE93Zzd0YVhxQkZy?=
 =?utf-8?B?OVRHaVJXc3h1TEdqbnJSUHU0NFBwK1p6MC8rZjBrbThGY1hzZmZ4NmRjVGdt?=
 =?utf-8?B?eGs2OTM2QTBlRmUzeXplN0wrZ1JLSnlWWlg0RGtRUDl1ZGpjS3lKNWdJeU1k?=
 =?utf-8?B?cStteC9qcVlaNklQK2lXdnVWZGg1bXp2Qm9ndmcyaHZNSzdRb2xjMm96YnpS?=
 =?utf-8?B?NUwxU3hhd05ldkYyRFB6OHFZbUVNbGVqejNWeVBtU2JiV1JTaTRZTDZ4RndC?=
 =?utf-8?B?SlZLcjc2UFhreUM0L0xpVjB6Z1NvSlJOSlR3ODhnSzRWbnNtSXJoc1NsUWl6?=
 =?utf-8?B?WDh3Nkh4LytzMXdwbGZNMzQ1SzNkMTF0NjE5TU5UK3Exc2hyYXZ3VlVEVnRL?=
 =?utf-8?B?aHdSald6SVU5T0ZLS1c4VXBiVElRWEJVMFNtMGtPc25meHJQVDhzRDUxV0U0?=
 =?utf-8?B?dEI0cVRHQTY3VERoQVZwZ1hVRUFwWmNzamU4OGZRRnJBc2t4aUJTYisrMmxr?=
 =?utf-8?B?ZEdQb3FCTlc1a1lhaWxFWDVnWGV1eUFWOTdHNE13elhXUncraGNobmhwbDNq?=
 =?utf-8?B?RFVNWG0xeFpKeExnK0ZPVkVyRHFhbHByb2tuTEdHeGY4SWhnK2RaN1AvSmFR?=
 =?utf-8?B?QlJUTERKUUNxVjFHRjVkOU9lUzhKQ2xFb1Z5eFY3NWkxNHJheVVFMW93VFc0?=
 =?utf-8?B?WjJ3ZXFtZXRXQi9meFBibXcydmV5ZVZKc0FjSm5KTnU2STFzdngzaTBPSFl3?=
 =?utf-8?B?eUxmR2FYdDFnMklERzNGOUxpMVE5YkxHdVl1aTFtYndiemJCZS8rT3BQZTRY?=
 =?utf-8?B?Z3VPdVRPdjBPWlI0YWZkV3pISzNUTGpxVjJWMWo3NFp5ZzgvSWc2enRBMWJ3?=
 =?utf-8?B?Yk5Kd0lhOHNPNzY3MDhDU2w3Y1FORkRvMGM0TllRNFBwZExSWFVOblYyeEF3?=
 =?utf-8?B?MWJ2cC94c3pvZ1ByR0toSzVmbUoyUFM1VmlEajFQN1ViUVlkWWhtUUp0d0Nw?=
 =?utf-8?B?THNBVy9JL09qWC9ra2NmSzdBOGRlenc1bjJhZnJSc080a3QxRDVSUT09?=
X-OriginatorOrg: cherry.de
X-MS-Exchange-CrossTenant-Network-Message-Id: 588c51e1-00e8-4312-5f17-08df5a95da6b
X-MS-Exchange-CrossTenant-AuthSource: PA3PR04MB11153.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 10:26:17.2669 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 5e0e1b52-21b5-4e7b-83bb-514ec460677e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: QEx7L10IJvjwPE8zKDNuCw4/pmb2wZ4sqcnRVMqLM+71Ky8z9AxomfeWDoPNtdh3+BWX0nTXJQC4kch4vBiUqj4yx4w6XA7OhrEfiuGtuww=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA4PR04MB9391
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Julien,

On 12/15/26 10:58 AM, Julien Stephan wrote:
> Upcoming documentation build fixes convert SVG images with
> rsvg-convert, through the sphinxcontrib.rsvgconverter extension, for
> the output formats not supporting SVG [1].
> 
> Install librsvg2-bin, which provides rsvg-convert.
> 
> Link: https://lore.kernel.org/all/16a47ab9-7334-42a1-b81e-9e8ad77908c9@cherry.de/ [1]

Reviewed-by: Quentin Schulz <quentin.schulz@cherry.de>

> Signed-off-by: Julien Stephan <jstephan@baylibre.com>
> ---
> Upcoming documentation build fixes convert SVG images with
> rsvg-convert, through the sphinxcontrib.rsvgconverter extension, for
> the output formats not supporting SVG [1] (Suggested by Quentin).
> 
> Install librsvg2-bin, which provides rsvg-convert.
> 
> This should be merged, and the CI image rebuilt, before the
> documentation fixes.
> 

It's only necessary if we actually build the PDF docs in CI, which I'm 
not sure we're doing at the moment (nor in your other patch series?).

Cheers,
Quentin
