Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94931606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 18:58:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=lctIlIxB;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=AhSmPS5a
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8BF5C61016;
	Thu, 17 Dec 2026 18:58:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id my_d8qxHVmz6; Thu, 17 Dec 2026 18:58:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4E37661011
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797533903;
	b=Rc2w/Po/jBcSxzlNqh6EZTLKbZm1dVb3CL+Npe5oofQ85GVL9/7lQCwoIFI7sp6ZFNyK
	 +FS4huPM1Tp8hpYEZ0l2p77DcXBnSk+/fIJSvGhR6DJHiBoQbgRvBGgG+CBDt8CA34Rea
	 bOTLbf3bzOJZjopz+qawWud0dGCXdPgchD6IEa/f0QES7K3hW1B0XhayxvVmkb7vJgG3L
	 brrBpdjvu1JjgQ9xnOn+bxgg4gMqHQCFZUJ0NGfumQFD3RiW+4zc2h5I+mEBU4Px0OXZI
	 klEJmqaLhdj0okFWRHBf6nIzEisySD7ZHwIy0Q1HeOSiVanpoJipc3ntd1FQvhhORZw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797533903;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:
	 X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=62YWbKJcoO8Y4jn8mtK+5eup87jPM+s6uz2PbYE29/w=;
	b=TiIfwIEHnhRFiDp0PM28PMluDFrg87ddb5zNoownIkq2vhgnGZT8KpEvXYmuKOAZk+Gh
	 zBfSlk89Y5ez6WxfN0gSfgS1KZxMc2QwUJMJqwIsFUOneDec1Ls2MvonQa/T78v+7l7QV
	 bRsbNV5TzcPqoLat7pT976XoQ9SBvt69ux0LKGX+M9xV8XlKkxCSBuFA3rdb2pJQPesVR
	 WUaoxXCygSX9gdBEm3qgXePJaheln56ryL3BhYyrL2VxR55/zb/U8PorGeobPAR4qnbNT
	 qR5MCU1AINIF41gWr3FusYBKYVmdAQauNFrhTJI9nmv9JIXI4fN1EY4vXN0FJXa/pKA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797533903;
	bh=62YWbKJcoO8Y4jn8mtK+5eup87jPM+s6uz2PbYE29/w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=lctIlIxB6Ommm/yccZRoHMLd2s/0wqcrqQikulqS21WgS54y/7IhBmUpX5d8kOX7B
	 CDNg9qEV5b7sv3IvZPoF/s1OXHZG2KPMOa8/KLWM/sAHjhKGasz1mXlrTTmq1Oppqx
	 OwPso/8Dms43kc/NXmuPkqVACquo3H3xMG4sFSUsTTYgCCa9qZ8JnvjMCIOg47zMp9
	 133NJA2i7i3KyR/l+cdKbxDp7EtaeyR51wN/sLqvxO2PWE5FvIrkbjWhko4DIaSUe4
	 hc1cAbsAeMOn//d/UsDriVfjrZvhwNhhF7W0mrrQhQW0JC19VxLrYHM8FkoiuVOSUG
	 hEsKDX8HEkncg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4E37661011;
	Thu, 17 Dec 2026 18:58:23 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id CB9602B1
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 18:58:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id BD1F34008F
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 18:58:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id o0EsL23F6poi for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 18:58:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 221CB40060
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:d111::2"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:d111::2;
 helo=ch5pr02cu005.outbound.protection.outlook.com;
 envelope-from=andres.cera@hotmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256
 header.s=selector1 header.b=AhSmPS5a
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazolkn190120002.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:d111::2])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 221CB40060
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 18:58:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=62YWbKJcoO8Y4jn8mtK+5eup87jPM+s6uz2PbYE29/w=;
 b=AhSmPS5aXDzmgF25vrVNy0BVnBHORzivxk+eOh26Ct4ejYjDmte4XIjJY35zL/xjy4i8gHrhx24iWkm3sDwyT0q9ldN3irCQLRQW9IMn32bP45UytGJI2tplBYOQpt8g+hL/lEFC/hXI/HSYIiIz3sR7VuLhAeYcTwcUuqw0+PDVc1yIEYfGT/Nw3OZbGRV30t1KfzxZu6aHOmK2iHZRggpWdaDlsAiV6CD2uBMf4dGlrK9Og8/dv/Ev//YHUXglg9HefQbcK2VyO0g2oFxns5u54o33RvO0c5/KGwA/TH2NA2NQARLeSRzyqtFVeRXyvHUdgOuTG/AC6knUP2B92g==
Received: from BL0PR07MB4132.namprd07.prod.outlook.com (2603:10b6:207:4e::18)
 by SA1PR07MB11896.namprd07.prod.outlook.com (2603:10b6:806:4bf::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 18:58:10 +0000
Received: from BL0PR07MB4132.namprd07.prod.outlook.com
 ([fe80::5e1d:b6c6:8df0:42aa]) by BL0PR07MB4132.namprd07.prod.outlook.com
 ([fe80::5e1d:b6c6:8df0:42aa%6]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 18:58:10 +0000
From: Andres Cera <Andres.cera@hotmail.com>
To: u-boot@lists.u-boot-project.org
Cc: Sebastian Reichel <sebastian.reichel@collabora.com>,
 Marek Vasut <marek.vasut+usb@mailbox.org>, Tom Rini <trini@konsulko.com>,
 Peng Fan <peng.fan@nxp.com>, Eugen Hristev <ehristev@kernel.org>,
 Jonas Karlman <jonas@kwiboo.se>, Quentin Schulz <u-boot@0leil.net>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>
Subject: [PATCH v2 5/5] arm: dts: rockchip: Restore early PD negotiation on
 ROCK 5B+
Date: Thu, 17 Dec 2026 13:57:58 -0500
Message-ID: <BL0PR07MB4132EAFD2D436E5709229803FB5D2@BL0PR07MB4132.namprd07.prod.outlook.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <BL0PR07MB4132D83AE2D5E20D921034B3FB5D2@BL0PR07MB4132.namprd07.prod.outlook.com>
References: <BL0PR07MB4132D83AE2D5E20D921034B3FB5D2@BL0PR07MB4132.namprd07.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: LV3P220CA0076.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:408:2c5::20) To BL0PR07MB4132.namprd07.prod.outlook.com
 (2603:10b6:207:4e::18)
X-Microsoft-Original-Message-ID: <20261217185758.4192041-6-Andres.cera@hotmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL0PR07MB4132:EE_|SA1PR07MB11896:EE_
X-MS-Office365-Filtering-Correlation-Id: f5dadf5f-2cf8-4532-2097-08df5c6fb196
X-Microsoft-Antispam: BCL:0;
 ARA:14566002|24021099003|25010399006|51005399006|6090799003|25031999004|260925184616899003|19110799012|15080799012|23021999003|5072599009|8060799015|40105399003|440099028|3412199025;
X-Microsoft-Antispam-Message-Info: =?utf-8?B?K1ZzSzR0cXZxQjJQWit3Zmw3QVREc2dHZjk0aUJjWHJ2MzZVYWtzQWRoQ28v?=
 =?utf-8?B?S3JPc3FGNk9vdzVYTmU4UjYrNzk4a1BNN2grODIvYklFdGNFY2UvZEZ3U05G?=
 =?utf-8?B?c1k3VDU1U2hWLzdCZlpSc2hRTTJLTzFzZElackt1WHFjMkx1MzRvM25tRU94?=
 =?utf-8?B?aVFKZGpidlZranJnWTZNYXl0bG42Y0Vwblg5WldhVjlGV0FtQ2tHSDY2MFFn?=
 =?utf-8?B?UjQ2ZGNCaVJYb2hDUzJod0VkZWhFQzRpeVc1QmI3cSsxTnFVSlo1WnhtUTRM?=
 =?utf-8?B?TW4rQklXYzlRMU5ha3pGQjg2ZCs2VnhwSjhuWk1VWWQyeVNPOHFzaGdKemRV?=
 =?utf-8?B?NUx0eTR2bUdBakVBV1NHRlZGZVIwYlhIc0JRVm1XVU9uUURGN0VkTmpQeTJC?=
 =?utf-8?B?UmhpajBJQmlQSDJHa1VmNFNwTGx5UlNHbnpwUlFxeUJITkZ3elRsM1pja0hD?=
 =?utf-8?B?dkdpVFZyWGRBUVdaR3JKckdNRG1lcjhWc2d0NXhWbk10bmJMSi9ERkhqOHdn?=
 =?utf-8?B?anF6a2FYMHgzYlFDdzV1RHl5UWFoMmVxUzBqK3VNTElFdzIrMitScVRMT0R4?=
 =?utf-8?B?cGVEQUM4aGJGczRlcUhybWZWZEU4bFU4Wm1RYmNCcWFPMmJtelJWbkcwK1pW?=
 =?utf-8?B?cXNPZGo3b1dST2QrUStwWGcxeXg5YndnOVBNUVVvN1cvZllrbE1DTmxwQzFr?=
 =?utf-8?B?V0FFc3ZXTkJ1MVByNlB1L0x5RTVxS2tIWmtsSVpFcU9FbGRobC9wblF6YWtY?=
 =?utf-8?B?NVVqRzNIUnR2d3JGZ1Q3NFFkSmlLajRINVlONjlFeVpDYjNiMkxzNjgwSlZi?=
 =?utf-8?B?VWEvd3VGSmNTQktzODFBMGVhTTIwUlFGQlpUZk1Ib0VUMVdHU3V2ZVNPTWNl?=
 =?utf-8?B?aURHejZGMVBTd0YzbkswQmlTRURIMFVhTlMycG55YkladFNzUFVtSUFLU2lq?=
 =?utf-8?B?QitGOGFtZjRyRGVBeTZiRkg3LzJUd3RtNStDV2JoR25LUlc2U1BpM0JveFpM?=
 =?utf-8?B?VmVLczZ2dW9PK2ViZUlDa01weVRJY0F6cnZaUDFxR3EwZ3diNUJHRkpodVMv?=
 =?utf-8?B?UW94ZHNHTVBlbnFtdnJwMmg3WU5MMTN1dkJBYlpoNzF2TTFGQTlOSklpSW1j?=
 =?utf-8?B?SU1aMG90VTVXQkpteFRUU1lhUTJJSUJ6Q3lMMktvWXZkNFZrYWd5M3RVeHBU?=
 =?utf-8?B?ODNkeGxaNFl0V3FmdlQ0R2lvSTAzWnY1dk4vbDNYelBzV21jTllpNHlPSjJ2?=
 =?utf-8?B?NDZLNE1MWjhyWXErb2lIdWJvR1VHWFFtb3h0UUNiZnNaSTZyVjVkaUx5WVN4?=
 =?utf-8?Q?/xq2UIypAH1K2q++DI6T6Bf3/d9B+90WbP?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ek1WRFBnRkFucWxmOTdZNTI3bkZNUUNDWGJvY1JnVCtaa1JWQ0NRME1QUkVB?=
 =?utf-8?B?aGh4OFNaVHJKTWxCdEgyMzdZWWVBdTVtMkVVZUY2V0tmL2hPVmxRZEZOYXk1?=
 =?utf-8?B?bDMxT3pWWkMrNHBEWHVpOVliVGwwYzJXdWRKeWZlZXJUNTgrdVkwQVdYZHJZ?=
 =?utf-8?B?S2ZXcG56dFdnRTFRM0J1amRqMXNaVlQ5ODFIWDZ1RGlIY0xrcDV5NnV5Q2pM?=
 =?utf-8?B?YWZXRXhZUUpSYXBiWkZyUXZaRE5YbU9WSXg1eDV2SUNYODlCaHBoSGhVN3Fh?=
 =?utf-8?B?WlEvb24xdFhTS0F2Q2xTVk1SZlVqaTd2MkovVndxRzlZRm9sMmlFQXVlWGNP?=
 =?utf-8?B?czdBS1U5RUZvS1MrMmUvSVM1amtZNWlTbnB3NzVJY3RLcDJ0bk9FZUw1NHdh?=
 =?utf-8?B?M1RSQkNhQ0ZnZ2lDT0d1WWNxUVprTFZ1dUpHRFV2ell0bzNiYVMybU44S3F6?=
 =?utf-8?B?c1A1NkYyQU5kME5DUlJYcGt5VmljdUt6V0VselVoU2x6N1dRbVdkVzJFL2t6?=
 =?utf-8?B?NUlpTjNCaUp3VXVuNTB0ZEdRSHJQR0JxaWs0SjYza1U0aWp4Um9nRk9FVVRJ?=
 =?utf-8?B?dTExUGxYV0hKWDJXc1hzT3JkdUVCZmxyWkt1b3NQTHRPbnJSd1FTVWFnS1ZV?=
 =?utf-8?B?YjlKSjlZUzR6d0pNT3RlZWtRaGl3SjBXSGJBWnZ5Y1ZCdzlRZ2FwZ0VJZ1Za?=
 =?utf-8?B?UEVERU94WWZMejRKaUpseXRoVVlFZklFT3FFdXJOZlY3T0RzVndaYVhXaTVI?=
 =?utf-8?B?YXN1L1FjOGhadXRHTDZCUGhzQ0FXdE50SXk1V0dFZmk4bGZmNjByYXdjbVRB?=
 =?utf-8?B?aDhLa1U3Mm4zZmdrWTlLc1pVdVplVFZBNnBteTV1N29LcDVpVFhleGxpRTkx?=
 =?utf-8?B?R2x1dWhCdStmMjhoOUdHeGFJalpaYzIzbmlXQ1FPbEZIVFN1Tk9rUk5ZWm9w?=
 =?utf-8?B?dW1oUmFJNktCUnRUbXBOa20ySEQrNTl4VVV1UzM0Uzk2SndiYjNtUFZVc1ZD?=
 =?utf-8?B?MHIzOVpDZVdPd3orZnNNNDVaYkxJTTVSeG1NSUI5aS9IalBmMDFrOW1iZGM2?=
 =?utf-8?B?azQzbm9zNUVITXZlK2ZuNE1OT3Vuc0dvMTFJbW95RE5iVGkxZ3dQWG1SejVF?=
 =?utf-8?B?QnFzbFQyRi9hSEpaaFpoOVNuTVQzRk9KaFFSeDZreHBxYW0renFYUUhxMjc5?=
 =?utf-8?B?My8xdVMvVzJPTlVOMWZPcWpKYjRRUXYrK1pEQnJwTzRTV0lKczJjZ1pWa0Iw?=
 =?utf-8?B?RVZ3QWFDYkU0UWZtTEJjcXJ0TlpYb0laVkVGY3hGbHJ0UkVvdXltcmVHWUFI?=
 =?utf-8?B?bmRjVmNaYmlSRktaWHFDdzEydFR1VzVQdU1ySURnb0M3Y0o5VEsxRHo5djE2?=
 =?utf-8?B?Y2hEek12SWhLUGdJWXA4OG1YY1RNUTMrVVN3Ylk0S3Bjbkc2a2pmYTlZcmZm?=
 =?utf-8?B?U1lmdHZ3cXdVbGlLUzJrRXNVRm1XamRKM3VGRGlJSDF0dDBxSHp6Ny8yTTk3?=
 =?utf-8?B?SnU4Q0dadjFQamxQSU5mQ0kvNVNxQ3dINklwYzUyUU8xR1BSVXNyVTZuMmh4?=
 =?utf-8?B?VHBaRVRTS3NZa29SQmVwc3VHbmhyZFFEZG9ESmU0WllPbXNURWpoZzg5SWND?=
 =?utf-8?B?NHFPMStqUXVyZ2wzOUQ3L2JVVDhXZVY4dXlqM3pkOWhXd1htcENsVHloNzg1?=
 =?utf-8?B?Z09iaVd2QnZzNTFMNzh0QXc0emZMZWVQejYxek5sU3htUTBobUhwQVZPRXNr?=
 =?utf-8?B?ZTNnbVl0Wjk4SWU2N1RYcDNySGNCR2hWWmphTGN1dzNJcnJJSGdSKzAyY1E0?=
 =?utf-8?B?bWpMUEJQSXdUVThPY0ZaaGxnOVBjdUxaUzBtUU5wSFpTSWc3UHQyR3EzU1dJ?=
 =?utf-8?Q?+Dm7vJyhCkj5Y?=
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-13ed7.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: f5dadf5f-2cf8-4532-2097-08df5c6fb196
X-MS-Exchange-CrossTenant-AuthSource: BL0PR07MB4132.namprd07.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 18:58:10.4795 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR07MB11896
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The ROCK 5B+ can run entirely from its front USB-C port. Its connector
is dual-role with a preference for sink. In tcpm_post_bind(), only
power-role = "sink" requests automatic probing. A sink preference
alone leaves the controller unprobed on the normal boot path.

Set the power role to sink in the ROCK 5B+ U-Boot device tree and
remove the role preference and source capabilities. Keep the dual
data role. This does not change the operating system device tree or
the ROCK 5B and 5T configurations.

Signed-off-by: Andres Cera <Andres.cera@hotmail.com>
---
Changes in v2: New patch.

Please apply after patches 1-4. Enabling this path alone reproduced
an extra restart on all 15 warm resets on v2027.01-rc4.

 arch/arm/dts/rk3588-rock-5b-plus-u-boot.dtsi |    7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/arch/arm/dts/rk3588-rock-5b-plus-u-boot.dtsi b/arch/arm/dts/rk3588-rock-5b-plus-u-boot.dtsi
index c07696c8..79663c28 100644
--- a/arch/arm/dts/rk3588-rock-5b-plus-u-boot.dtsi
+++ b/arch/arm/dts/rk3588-rock-5b-plus-u-boot.dtsi
@@ -1,3 +1,10 @@
 // SPDX-License-Identifier: (GPL-2.0+ OR MIT)
 
 #include "rk3588-rock-5b-u-boot.dtsi"
+
+/* Negotiate power before Linux when powered through USB-C. */
+&usb_con {
+	power-role = "sink";
+	/delete-property/ try-power-role;
+	/delete-property/ source-pdos;
+};

-- 
2.56.1

