Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEF8F606A31D
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 12:53:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=DvS3X9I+;
	dkim=pass (1024-bit key, unprotected) header.d=cherry.de header.i=@cherry.de header.a=rsa-sha256 header.s=selector1 header.b=n58Z8zwY
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9A4488224B;
	Wed, 16 Dec 2026 12:53:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AoWkK7dY7E3b; Wed, 16 Dec 2026 12:53:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 83C4F82240
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797425637;
	b=ZIBpGky22abLOIpI96LNyORGBs03n+SczTyH4dzExZBBzKxgMhpd72gOwXEFLCZzXj8U
	 hmER2EupwcMixlthmQUVC7Dedsyf7EsHB7+fjUmmeX8r5DeoFROslscIAqRiGuCvgttA4
	 mAWaULhtULl2nCs3GZEazC3e8/sK3PD1D3MTrbkQ4ULXE4a2V2j1CMBeLvsTV+jE8F0mP
	 icCj/lzyNGUQNov8hVfAIeBWMWzRx86MnOe+KeXk0gictzXYBuuMfdsRmRRliOMWtEvME
	 wvO5WxeGIK9PVxNn/UapsS1HnAE9zLzajw/PsNPX8x+oC1n4YnupKb4X8CUppvA9sAA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797425637;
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
	bh=7897UIgXGfsN2RADjIvvKHVYaDWEH8kaOC8MY6oACWY=;
	b=HkDgVrG0ecUmWBDzG1cnXhXJ+r4jlaAlOXH6n9oLsasb0i6SMC1edTly/YEqf2xGdFtO
	 H1gqUNltG2TBQ04ygMBQWxHHYqrIOnJ5TnVHbV8hsqWhjoZt/NPB03XnllF3IY+2C/j8v
	 uYxya+bF2x8gUWCMSvoGrWJMrSLuz6U+yzyhar9y2BN9A+aEoGEx2APGTefl/lJnj+SMZ
	 KDFfQd4wgtHzmm2vun1nbChYcZlY2b5Lyhp93xvdFdcoTud+69vVLgbfwOOEsuYt2eEgv
	 guyERy4iH7qhhM4nhmAYw0qfrnshj4tj50dRByq8820hs37wO6LEAh2rvBylWrjVpVw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797425637;
	bh=7897UIgXGfsN2RADjIvvKHVYaDWEH8kaOC8MY6oACWY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=DvS3X9I+GxBsoSlp0BbNi8rEw7bkd0jwbczmVKak+La6Om4h5BUD7ocmrJgMFuCwg
	 UKEdfg/Kx5A/exf+SBel+MSYwV/R2npgZ7MTVt9kqWDGEA+0rwJ5HhSwIJ5pm+k8NJ
	 q5FwoghR2S1xNlW/UsqHA0yAo4R5yzV0all1WUQuVJQf7AaZiYYy8pa3Cs/UxvclBJ
	 G11WE0tYQ0mZcvVP0+zUhrLADLQK+ijJ046yJ17ZZkRXuoicsslTf5oa930CwL/WDO
	 KxcFIvQ+w3tkub32ifYgt3s7xWqlKpj7VF0ZW6mPuayjb/wybsCdIFwKOcOZx6xkYb
	 OZfwSysS+P7bw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 83C4F82240;
	Wed, 16 Dec 2026 12:53:57 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 46179372
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:53:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 2BD1A60A8D
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:53:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nCKrvafpKc02 for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 12:53:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D26A56084E
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c202::7"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c202::7;
 helo=gvxpr05cu001.outbound.protection.outlook.com;
 envelope-from=quentin.schulz@cherry.de; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=cherry.de
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=cherry.de header.i=@cherry.de header.a=rsa-sha256
 header.s=selector1 header.b=n58Z8zwY
Received: from GVXPR05CU001.outbound.protection.outlook.com
 (mail-swedencentralazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c202::7])
 by smtp3.osuosl.org (Postfix) with ESMTPS id D26A56084E
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:53:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cherry.de; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7897UIgXGfsN2RADjIvvKHVYaDWEH8kaOC8MY6oACWY=;
 b=n58Z8zwYGjm+0eDxhTUPB0pZOFSVI8H9mFNIEbQ6A/8qdCGv6N7AZpsEuxQ09iOxaYbvqV9vK2PoCJgWTbQdrL7WpllgadiFQnuGK79oI8f0v7QNzyzg8j3p50JKUK4A9k3OTDoXYIlS0Bmc4i3osgVkMGHprm0xqMwH5wPa5po=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=cherry.de;
Received: from PA3PR04MB11153.eurprd04.prod.outlook.com (2603:10a6:102:4ab::7)
 by AM9PR04MB8163.eurprd04.prod.outlook.com with HTTP via P2P;
 Wed, 16 Dec 2026 12:53:45 +0000
Received: from PA3PR04MB11153.eurprd04.prod.outlook.com
 ([fe80::6b02:c0eb:95a4:3c3d]) by PA3PR04MB11153.eurprd04.prod.outlook.com
 ([fe80::6b02:c0eb:95a4:3c3d%5]) with mapi id 15.21.0709.014; Wed, 16 Dec 2026
 12:53:44 +0000
Message-ID: <194bbe0a-2a22-4f0c-a377-153028228033@cherry.de>
Date: Wed, 16 Dec 2026 13:53:42 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 1/7] fastboot: block: Fix NULL check on blk_get_dev()
 result
To: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>,
 Mattijs Korpershoek <mkorpershoek@kernel.org>,
 Guillaume La Roque <glaroque@baylibre.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, u-boot@lists.u-boot-project.org,
 Tanmay Kathpalia <tanmay.kathpalia@altera.com>
Cc: Tom Rini <trini@konsulko.com>, Carlo Caione <ccaione@baylibre.com>,
 Dmitrii Merkurev <dimorinny@google.com>, Peng Fan <peng.fan@nxp.com>,
 Jaehoon Chung <jh80.chung@samsung.com>, Julien Masson
 <jmasson@baylibre.com>, Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>,
 Sam Day <me@samcday.com>, Francois Berder <fberder@outlook.fr>,
 Vitor Sato Eschholz <vsatoes@baylibre.com>,
 David Lechner <dlechner@baylibre.com>, Pengpeng Hou <pengpeng@iscas.ac.cn>
References: <20261215-fb_gpt-v5-0-7af8fddc07e4@oss.qualcomm.com>
 <20261215-fb_gpt-v5-1-7af8fddc07e4@oss.qualcomm.com>
 <xhkdby09qmrwu.fsf@mkorpers-koolstof.csb>
 <6e675377-6d83-46c9-908a-6374e033277a@oss.qualcomm.com>
Content-Language: en-US
From: Quentin Schulz <quentin.schulz@cherry.de>
In-Reply-To: <6e675377-6d83-46c9-908a-6374e033277a@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: VI1PR07CA0256.eurprd07.prod.outlook.com
 (2603:10a6:803:b4::23) To PA3PR04MB11153.eurprd04.prod.outlook.com
 (2603:10a6:102:4ab::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: PA3PR04MB11153:EE_|AM9PR04MB8163:EE_
X-MS-PublicTrafficType: Email
client-request-id: ebd91a4a-9c54-4a4c-aa40-7aee3d2630db
request-id: 5244fbf3-4c4a-42ff-2283-08df5b739df5
X-MS-Office365-Filtering-Correlation-Id: 5244fbf3-4c4a-42ff-2283-08df5b739df5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|7416014|376014|1800799024|23010399003|366016|5023799004|56012099006|11063799006|4143699003|261009223027099003|4133799003|22082099003|18002099003|261022115727099003|261102123227099003|261028144727099003|261022105027099003|261026135527099003|261021130227099003|261021133027099003|261021123027099003|261021135927099003|261022075727099003|261026130827099003|261022113327099003|261026121527099003|261021121427099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: qjx8g+5aWGNGbcyu+JQ4inZFJHZSbXK9x42C25J8Cpx1Gxa9qxbxrCKbQVUXn/SFTUUReRYmMcmQ9WyGwi7rU6+lzvQTon4zq5ARh/swk7yxEnntOhFln80waR6/dT5bxl99LZi16t36thLjzzllkhp4Dvrw+hHImy3qd5Vr+dtRt24Y/hWeqt201NgALxFuNpSZTNKP9pZ9YgTuU02O8L1PF0e6h3LQZ2Bg2EYr29zUIKEgDlbjn/TmoTFsEM0uD7rv03M1c5lt13HaNi+Cuf1fysE7/+F+KbwWS50ORhX9vVyGo8nYrdhpoU6BkQ4cJE7aMHdBhZ+y4YVuy/IZYAvZPxTF6U6CBZOytvO6c8al1H9IGPx85V472YTUKp+ghzLc/Ppj5htXcI2uNqGbsSgTih3uzLVewl7jLOeebUAdzuz2/DUZ5VbRniEd0zCxmKKFaXxB4rRWYzX6FFNTG3/e0BnZhmMEQXWTn/QETxN7/1gT/AND2ri0lyA9+jO/x/iqO1tsQ80pA38KKI+m1s5PuHPAV0iZADA1FEe9U7VTG60nFIMh50iHkNP9yaQjPVM4rabo8GdHKSaKjtKrES/pbxjFuYU77vcckaoRxg8=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(7416014)(376014)(1800799024)(23010399003)(366016)(5023799004)(56012099006)(11063799006)(4143699003)(261009223027099003)(4133799003)(22082099003)(18002099003)(261022115727099003)(261102123227099003)(261028144727099003)(261022105027099003)(261026135527099003)(261021130227099003)(261021133027099003)(261021123027099003)(261021135927099003)(261022075727099003)(261026130827099003)(261022113327099003)(261026121527099003)(261021121427099003)(261026140227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?NFZjc1VzNUloZjdrYnVjSXgzazZuemJlenlyYUZtc3ZrSVUyWGFSbXZLcy9U?=
 =?utf-8?B?ZEdFYXg3aFpCb3UybHhlUlp0bzNCNWp0TjF2Ync0eXhOTGx1WC9DWFhFVlkz?=
 =?utf-8?B?UGFJL2l4cXBKaHhpK2wrZlp0aVdGTzlYaXJxU0l1QzNTN0hXdTdpTGU5UnVx?=
 =?utf-8?B?YzVxYWY2N1pacHZ6bjc3OTRyTTNFaEsrZGR5bk1ieWVDWDRnaXkvUFJyWHJp?=
 =?utf-8?B?ZW4vUXhBeHZKQk1WbjcycC9oUGs1cHJkV0NnQVc5dDU4VjlqZktuaVhWeUky?=
 =?utf-8?B?RFU4RU5FV054Tm1TK2h0aW1HZ2c0YXB5WkhhS0lLcTNZaGc3V0tiUHhRTFhD?=
 =?utf-8?B?N0pYUURkeVhNTWQ0MVRGUTlnNFptd3M3ZGpFcy9ZQStKSlllM0JxM3g2dXM1?=
 =?utf-8?B?Y09JTGRqVjNIcmJrc29ZZVZCMFFaVDljazhPRmdVRVRyY3RVZUMxdDVxVW9B?=
 =?utf-8?B?WitmeEo2SGpqWk1WeUY0NGJRQ21pM21pUXluRXFSM3dodWpldFpLZTJHclZ3?=
 =?utf-8?B?R0l4N1BoV3ZWbjA1VEpHbDU4MDZ5MUgxNDQ0bWREVjhFd1pVbjlVMTlkY096?=
 =?utf-8?B?dzVEUUx3MmFPSmhEUmhDREQyWEFOcjRqcE9NdzE5MkdudzZFTkdnQUxpdFdP?=
 =?utf-8?B?enRZTkV1QWJCZUY1QzR1TUc1ZDd3ZlNhWVFYbDR4bllzYXFOek41d1N6czBJ?=
 =?utf-8?B?RmRsc0VhSnFyOFllWmx2RUpZYzlxMmUvTXdJSDllaDlMaGhEV0RhaFZ4NGFL?=
 =?utf-8?B?TklVUkNSMWR2NzNtUUV3V0lhcEY1UnFHNkx6OWxYL1NKOTZUQjlTRVBvVUtM?=
 =?utf-8?B?Yk9UaVRKelVuMGZ6WVZsbXRHRFJzMGxzNUdjcGxLV1dqK1BWeFN3WUF4cmVL?=
 =?utf-8?B?NE9OTHhqOG42V25DV0xxa3ZNVndBeG0wQnRZYUJ5VmoyVFBkNVNpYkI4UHBs?=
 =?utf-8?B?ZzdrWnI5WlVvVloxUWU1L3dJVmIzYkQxMDc5UjFOVFg5Mk1PM0NrNXNDSmp3?=
 =?utf-8?B?TklWMURSelZnak9zbjlDTFpjRmhra3dMc0Rjdml4LytadHNXWnlzZUhIWFQy?=
 =?utf-8?B?SHhZUjZFRE1IZmhVYjl2QlRVSDBpQ0g4ak1nWFhCczQxTDBBcy9TSmRvUEd6?=
 =?utf-8?B?L1dIZEc3RUlQNHFGSjVwVXNwbFoyY0xYQ0xOWStuVGxNSkhtcVp1RWJkM3NW?=
 =?utf-8?B?TWZFRlNqRGtWUk9HOGp2NG00S3BWOU9SOVdlQXNKcW1qRU5qNGFHc1UzYmhQ?=
 =?utf-8?B?SGdQVmxtMnpJbjdkV3BvUEJhdkJLMGRybnNzMFBNSjhoNzJRRGtWb3NWc2Mv?=
 =?utf-8?B?MVBQdVZtMkJVanNYb2x6M0QyNXZBOGVFTWN2ODg5SXA3eTBjSnBaTHliYlJs?=
 =?utf-8?B?eFJ0SE1ZY09YSVJNTlRIYWhqWFdsR3FqLzRvL0RRcmM1ZnBralZlUUhqeC84?=
 =?utf-8?B?dGduOTB5TTlScW9ZTE5KQWV3MTl6R2JucDZYVlBiWG5mamc1V09COUg5NjEx?=
 =?utf-8?B?cW5FMkV0RWxRd1JQMFNpZzJISGJZWmtickJjNHQwQWlHWndIWUFFaXowWjEv?=
 =?utf-8?B?Y1ljcjczNmdtcS9xdEl4ZUJQMUc0U3h2Um1aWjJZVTNjVURJTEF5Z1BiNkly?=
 =?utf-8?B?NEc4Zm5LRGdOVTlYZEIvRzhWQWtoYk50di8wYVRhaERiL216bXRTZVZrYzZi?=
 =?utf-8?B?QTBhbTQzNWVNZ0Z5R3lWTnhWOEVvdk8wZFhBakRjSUxFSEZlNS9nS1lOV3VM?=
 =?utf-8?B?QWxEMGJ3Lyt2TVVUa28yVm9nVjdDTUdtWmNJY3BHdEYyUVdraWxnQ2VTKzI4?=
 =?utf-8?B?a2VmZzdxdGlabGd1UTF5WVBVQURoQTk4akg0MzRxMUZQakxMZ2Y0TGhlV1Jj?=
 =?utf-8?B?SDlXQnV0cXdGV3Nma3VZM1Vyd2NTOTA4RzVwb2k0UlNuTjk4dERpdS80Z1pj?=
 =?utf-8?B?bW1kMm5lbnp2TkNHdDRPTTVsUXBTc3JldCtxQi83aUcrWklCNlNNdTV1cDZw?=
 =?utf-8?B?YWNnSFE1TnJOclpZMnBEM0RIL1RtWFFVRXVVcXg0WmZnWnZUc1cvODVPeTVz?=
 =?utf-8?B?SktnZjI4b2owTEhMMm1TTnpLMzBQY2QwTjU5aVVLV3dGQkVQcmJhNUVueHJu?=
 =?utf-8?B?Sy94T25EbXVlaEV5MnlpVHVPR2NYQWlCWEpYdFRQOHdNZ2dwVHBBb0VWYlpC?=
 =?utf-8?B?RnFxT3NSWlE2RWRUU1BrRWVXMGNNV2VmWldnUnB1N29NVXNTQzZubjNSaVFG?=
 =?utf-8?B?cXBpS2hvM1ZFWW1GUWdOOTV2SitMbEltUTlnYmtDNVdFWmQwT1c0UmJUTVlh?=
 =?utf-8?B?QU11Vi9hRWMvY3ZWa2ttRW4vamNmSHhVK21sR3VZV2RzZkVZTjZmUT09?=
X-OriginatorOrg: cherry.de
X-MS-Exchange-CrossTenant-Network-Message-Id: 5244fbf3-4c4a-42ff-2283-08df5b739df5
X-MS-Exchange-CrossTenant-AuthSource: PA3PR04MB11153.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 12:53:44.1308 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 5e0e1b52-21b5-4e7b-83bb-514ec460677e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ZKzIpyEKrSflYrO1h+fGKSKL/Y5KKCtk3JP6lmSQQLFP3wa/P6pncfCGDnA6FwQO3smNiiG/yPvy0eGzCVOng+1gfu63DmtADKd9gb3gC18=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM9PR04MB8163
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Balaji,

On 12/16/26 1:19 PM, Balaji Selvanathan wrote:
> Hi Mattijs,
> 
> On 12/15/2026 9:56 PM, Mattijs Korpershoek wrote:
>> Hi Balaji,
>>
>> Thank you for the patch.
>>
>> On Tue, Dec 15, 2026 at 15:17, Balaji Selvanathan 
>> <balaji.selvanathan@oss.qualcomm.com> wrote:
>>
>>> fastboot_block_get_part_info() stores the result of blk_get_dev() in
>>> *dev_desc but then tests dev_desc, which is the caller's pointer and
>>> never NULL. If the configured device does not exist, the error is
>>> missed and part_get_info_by_name() is called with a NULL descriptor.
>>>
>>> Test *dev_desc instead.
>>>
>>> Fixes: 4bf92b541af6 ("fastboot: blk: introduce fastboot block 
>>> flashing support")
>>> Reviewed-by: Guillaume La Roque <glaroque@baylibre.com>
>>> Signed-off-by: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
>> I already reviewed v3, but the trailer was not applied:
>> https://eur02.safelinks.protection.outlook.com/? 
>> url=https%3A%2F%2Flore.kernel.org%2Fall%2F179689627552.91736.807913961341694651.b4-review%40b4%2F&data=05%7C02%7Cquentin.schulz%40cherry.de%7C38fdb4dddbfb4e9d467a08df5b6ee6cd%7C5e0e1b5221b54e7b83bb514ec460677e%7C0%7C0%7C639330204020790326%7CUnknown%7CTWFpbGZsb3d8eyJFbXB0eU1hcGkiOnRydWUsIlYiOiIwLjAuMDAwMCIsIlAiOiJXaW4zMiIsIkFOIjoiTWFpbCIsIldUIjoyfQ%3D%3D%7C0%7C%7C%7C&sdata=K8GpR5FIQpX3bcU%2B3xl41XhCdSKpQRYLWoSdag%2Butf4%3D&reserved=0
>>
>> Adding it back to make sure it gets tracked:
>>
>> Reviewed-by: Mattijs Korpershoek <mkorpershoek@kernel.org>
> 
> Added the Reviewed-by tag in v6: https:// 
> eur02.safelinks.protection.outlook.com/? 
> url=https%3A%2F%2Flore.kernel.org%2Fu-boot%2F20261216-fb_gpt-v6-0- 
> d13d53e8806b%40oss.qualcomm.com%2F&data=05%7C02%7Cquentin.schulz%40cherry.de%7C38fdb4dddbfb4e9d467a08df5b6ee6cd%7C5e0e1b5221b54e7b83bb514ec460677e%7C0%7C0%7C639330204020849656%7CUnknown%7CTWFpbGZsb3d8eyJFbXB0eU1hcGkiOnRydWUsIlYiOiIwLjAuMDAwMCIsIlAiOiJXaW4zMiIsIkFOIjoiTWFpbCIsIldUIjoyfQ%3D%3D%7C0%7C%7C%7C&sdata=ZLPYab58BUDESGeETRs%2Fq%2F7aT%2BnP8oPb9neRQQsNCuE%3D&reserved=0
> 

Please, we don't need new versions only to add trailers. b4 shazam is 
perfectly capable of adding it automatically when applying.

Cheers,
Quentin
