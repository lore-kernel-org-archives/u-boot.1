Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7610D606A31F
	for <u-boot@archiver.kernel.org>; Fri,  1 Jan 2027 02:01:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=BtYODoKJ;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=qzaCf1nh
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4EE3F4062C;
	Fri,  1 Jan 2027 02:01:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AnzdhwKourQn; Fri,  1 Jan 2027 02:01:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 2CC2C40568
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798768906;
	b=dFsiu50m6we/oB7lLoSZ1524+yYljaU8nWpyvJ/3irqRbvBqtXR50Sfqx0AvLe8sPUOR
	 I3Eg0vvaMRomSkgksPFsuLJtXu4bSZAIok/i5rtOGVes3ypaoXuvReUOokrlN3MQqex9D
	 wdGENnOwgoU0ZCGSrFGYYilzJ3OIFWsgTkdF96QDhLd6uI/fHqp75HLzYVlDSfHctmwk8
	 v5w5CLOV33cDw8L+uNHYwIn5Nv5fezLRZjzev+8jEEtCvcpszCQHZu5xuS0p/kCiOQXes
	 hxNsQLJAgfxD2772tqbG6mrV3MjutFLRrCTsVjqE9JVwrdSOhr1Q8eMdTvuSZeMCZVg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798768906;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:Date:Subject:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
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
	bh=VIUbtYGG2IfxWPpQI9wmYrgLLs9+gIXz7/Z1GRTjghY=;
	b=oQx6Ypgjm6tOQ/cOLSBmR7Hvm9R1ZLeonTEnejwp4lNaXajjJ6ShdN4wFHzo5X3FynxX
	 GEwOlSEhspwDzoUHH8VgBMkk6fXXbvoP7eHvpA1fOQWXam7su/y+Jy6J8KvRcgR2R1XnD
	 m+mh74mJQd/J8EabACl7BnyZkIyIT1LkUjMkYHn02I+0w0+AtfaDE08/UZTazIiDFVvx3
	 bpSTFnmwXhSrlxYKS8q6ATlBAnmXjL4SSCS1eNUUbp48mjQtlaHt6NPtqhVjhwabuxvQ0
	 pN+CjDo950SWfWlhP9EVdmgp4+8b442AsInH94eRzI6wSb0CzqKhfDDx2eF2F1K5MMg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798768906;
	bh=VIUbtYGG2IfxWPpQI9wmYrgLLs9+gIXz7/Z1GRTjghY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=BtYODoKJ/jHo8S2VZzZqJDZ3MHmtvA4fDc3gsUX7/iJUcdOSbP2pQe/QNXZjBRz0U
	 ZrK4Bu+I4qDfRHwRsaPWADH32Azzs8S5fm9YEcIRdo3zQ9f2QWHq/YSRLTi+4QedxT
	 ANzeAFlZZ4e+aD2UNVBHDmdAfjF173QMYy3C0NDTTT5PGI7Exu/X/9dH+ngTRR0N3f
	 I24uj+AFgGu4fkk7xeQSIqfVI3OeobbgBPpdRgE1lED5bJH0Vib93/k9f7UTiBecSn
	 UYBWRFLHPtkaViZkvQX99PU/7IHnt68tGzqaA+RKWXdVS3yKiAUGmLm+azAJUFKT0J
	 BK2MW0V8AnJpA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2CC2C40568;
	Fri,  1 Jan 2027 02:01:46 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 452B1DC7
 for <u-boot@lists.u-boot-project.org>; Fri,  1 Jan 2027 02:01:45 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 374C7607D4
 for <u-boot@lists.u-boot-project.org>; Fri,  1 Jan 2027 02:01:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iXPZLAI65glt for <u-boot@lists.u-boot-project.org>;
 Fri,  1 Jan 2027 02:01:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org D85DC606FF
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c201::1"
Received-SPF: Permerror (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c201::1;
 helo=am0pr83cu005.outbound.protection.outlook.com;
 envelope-from=peng.fan@oss.nxp.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com
 header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256
 header.s=selector1-NXP1-onmicrosoft-com header.b=qzaCf1nh
Received: from AM0PR83CU005.outbound.protection.outlook.com
 (mail-westeuropeazlp170100001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c201::1])
 by smtp3.osuosl.org (Postfix) with ESMTPS id D85DC606FF
 for <u-boot@lists.u-boot-project.org>; Fri,  1 Jan 2027 02:01:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com; 
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VIUbtYGG2IfxWPpQI9wmYrgLLs9+gIXz7/Z1GRTjghY=;
 b=qzaCf1nh/OCQYLlPymWqoOftxJPbDInWMc6PyWLFutSEh6vHKL5WdqRKyDps2FguFd161Oc1YdVLjO+fTJLCtpq5U+qkW6GBN53PdxSOflyOmDdC56MmOnQqKRP/7AANl1GoB1un3DSCD/IDC+RQs2eo1sam2z4xwUvfwrNFReuJ4kEvyY1VjCbGetpIQSE/cCLYPGi6KeEXi0W45JFJrkJ+WqKEw0UN3xm2hamvw4KMJN97E2TSGEExyTLc6CgYv9o7dSuriPT0QAIpuxmJHdeezFrwTxigSUPKhHvzDuIGqPrhz5GeXlNFkEZrS0Y5+NQDvnNO/F0AZvAkLWB4+Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com (2603:10a6:20b:24d::9)
 by GV2PR04MB12607.eurprd04.prod.outlook.com with HTTP via P2P;
 Fri, 1 Jan 2027 02:01:36 +0000
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9]) by AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9%5]) with mapi id 15.21.0779.010; Fri, 1 Jan 2027
 02:01:35 +0000
From: "Peng Fan (OSS)" <peng.fan@oss.nxp.com>
Date: Fri, 01 Jan 2027 09:56:54 +0800
Subject: [PATCH 3/4] arm: armv8: add frame-pointer stack traces
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20270101-dump_stack-v1-3-4995fb517cfb@nxp.com>
References: <20270101-dump_stack-v1-0-4995fb517cfb@nxp.com>
In-Reply-To: <20270101-dump_stack-v1-0-4995fb517cfb@nxp.com>
To: u-boot@lists.u-boot-project.org, Yao Zi <me@ziyao.cc>, 
 Tom Rini <trini@konsulko.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Heinrich Schuchardt <xypron.glpk@gmx.de>, 
 Casey Connolly <casey.connolly@linaro.org>
Cc: Tim Ouyang <tim609@andestech.com>, Leo Liang <leo.liang@sifive.com>, 
 Massimo Pegorer <massimo.pegorer+oss@gmail.com>, 
 Greg Malysa <malysagreg@gmail.com>, 
 Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>, 
 Thomas Perrot <thomas.perrot@bootlin.com>, 
 Josef Schlehofer <pepe.schlehofer@gmail.com>, Peng Fan <peng.fan@nxp.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: SI6PR03CA0004.apcprd03.prod.outlook.com
 (2603:1096:4:285::16) To AM8PR04MB7874.eurprd04.prod.outlook.com
 (2603:10a6:20b:24d::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM8PR04MB7874:EE_|GV2PR04MB12607:EE_
X-MS-PublicTrafficType: Email
client-request-id: 30ceae31-4de0-4262-8e91-1dabc24fa19c
request-id: 225363e6-534c-4f94-6e4e-08df67ab2a55
X-MS-Office365-Filtering-Correlation-Id: 225363e6-534c-4f94-6e4e-08df67ab2a55
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|23010399003|19092799006|376014|7416014|261223233116899003|22082099003|18002099003|10067099003|261022115727099003|261022075727099003|261022105027099003|261028144727099003|261021123027099003|261021121427099003|261026121527099003|261026140227099003|261102123227099003|261009223027099003|261009221227099003|6133799003|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: KKzZpz6oWNuVnCJZz7iZ2kiK8cNwLhbq32BmqQzlPNuHeP1+DHYuX6A0zFd7TFHH4cbEKhSRI3583QnNgTLRQE2VhLLE0sm09+B370zA/qbjgHKM2fuRWuDO4txlzVTd/HYNngMkmMAJJnXjCr+NyMs0VrRZGPtTRT05rsyK3AOkIO2UX0KQwJtCaorRAc6cYIscuhZ7e4JAIouDhdp1BGcWp84UG9PGDo6/eTYNfZbasoy2UlQKjD3DezD5rrcBE1DOs5qzaYO7YJSyNfZRqfNYIHqQ3H1WiXzZak9CsmMvz+yin8dJ/TMfyUujIKQ43xq98F3BVhR+1rBm07fgmv2HQ0mSHcLco+mKfYiCs68hr0wubxYofjrR6fiKmjL8UuT4ZauZAS6AgmcwPMnLMpwkLx9Gfyb1GYBn7J2IDcmbfXoqHqJDc668Rbx4vwH3vq+G4z16hsSKYgKrzjYLDz5u1vx3MQCwleOuOEgvgXxW9g7bj0wtV8vtpeDdmO0NAFVpTynNmBGIn+JdqSdIox1pEbx3PwAgwE7970kolXaJ+0SrYZ/ZhUtkqLmJw6rzaemVgYxN1FY3q544kH2+gdVytfVx8FGWkxlsxMqNqu7DKZswIT3FVNEaSSEx0P1k1Xc79v6XSqVYC/Rgd4mAZjOaff2/TwnrePfLF9u1zAE=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(23010399003)(19092799006)(376014)(7416014)(261223233116899003)(22082099003)(18002099003)(10067099003)(261022115727099003)(261022075727099003)(261022105027099003)(261028144727099003)(261021123027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261102123227099003)(261009223027099003)(261009221227099003)(6133799003)(11063799006)(56012099006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?bzlUcHM5Z2I0TGh1WThIYlN5VEZCQ1AxVVZ6RHd1L1IwZm9mVmVkTVV5L2h1?=
 =?utf-8?B?Nndwa2h1RExNbW56bGxZWEpENERYZkpOVDByOVB2MXZYMTZwM1p4WEkxRnAw?=
 =?utf-8?B?VjkvN01CYlNEQjZaZjhZWUdKRld1eWlheVVaQm5qeFZrTlNqcUxXa1dpN3hY?=
 =?utf-8?B?M3pmRlZHcEJwbE83U05qT2dDZ1EwM0YvYjhzTzM0YzNmaG42eHh5c1NiQlFH?=
 =?utf-8?B?VjNOd2VBZ2p3SzNmT25HMzNiaWdqVU9TUGdUQThyRUFlQzVQNWRtUis0SlJZ?=
 =?utf-8?B?bk9BU2p5d0QzUWsrSG1hK0hMR0o4WTJjTkZ2cHVXc0J4TUY4YnZUV0lwZFNN?=
 =?utf-8?B?Si9xL0RaMVVzTnYwV3pJcnpNVjJoVzlNM2pOVTJ0VW1RN2g5ck9LUm9wSC9y?=
 =?utf-8?B?aENOV2xwWXJiSWxSZXZnZ0MrUFllalhURzY2VkpVNSswTUQ4QTE3WGNDNHZh?=
 =?utf-8?B?Tm81VGpOZnlNVFE0cW9VMURSZHdRK1ZVN2RYcTNIcUNOOXJaeG5pby9hMWRM?=
 =?utf-8?B?NXh4L2NiazlreXkrQ0VTd2pTRHJFS1N6L01wNGlQdExDdUFUQjN2ajR0ZmJH?=
 =?utf-8?B?NE1pR2ovL0Iwa05ob3ppVjArU0ljeEFWNkp0N2Z6VS9wY3RMT3J3TmZZS2xQ?=
 =?utf-8?B?TG5MbG5uTWNoOVdNM3Blbnp4ZGc0M2daVjMxSnNQVU9nUXVZeFRBU3Y4UjdI?=
 =?utf-8?B?ZUVqNkY1YllBMkdtQmFuUVc1TTVxUDZNRDBoRmFNUFJ4cjM3WVMyR3Q0Z0Rh?=
 =?utf-8?B?VHFZeXNOZ3lUZ0Q1NDk0WnRpeVBFUTZnSldUNmtZcjFSNDNIU3NKRks5OFpz?=
 =?utf-8?B?dSttaFQ3VVB1ODQ3WW1nRG9lVU5BUW94VUp3MXh1SUY4RTI5UVhhWThvQnU5?=
 =?utf-8?B?ZUdPYWszeVE5ZkJmNm01T3N6RDhSK0RqbzVqeGdOcG9QVlJxeFNZK2xRZTcx?=
 =?utf-8?B?bGNucE9hQWRYbCtUQURQTVJUMzA4U1VRSVBhWGZSWm9qL1lWQjJ4djZPTDkw?=
 =?utf-8?B?ZUp1OHJYNDNBMFBlYytUMlBBTGN4ZzduTmlrc2ljenFWSDJEaEo0eEhyY3Br?=
 =?utf-8?B?VDdkb0FjTTFFTjFPa0kzdWhMTVEzRUFXTDhkN2RUZm1pQWxnYWVnd1A4OEJk?=
 =?utf-8?B?TlU2RzNWbC9LZDFoeFo0TGs2LzJ3Y1doYzZhY2QrQ2FxSkQwRVk2THVUcVF5?=
 =?utf-8?B?a3I5RVBvcFVzNnc1MVJkTFdFZmR6Z1o4YjJ1WFg3SzZubXVMRWNmVDlLNTM3?=
 =?utf-8?B?cytmeE9ZQ3A1N2xpRXExUnZQK1k3aTh0aHZIWlJ2Y3RZeW01czhQWGRISTI2?=
 =?utf-8?B?ZW5LWVZwbExIZTE5QzJCUDZGSkRSVThpblNxRjM5b2JnOEE4bkZRM2VYdnJl?=
 =?utf-8?B?Mk5nSWFRSjBtVnRwam42Vjk2MlNVempDa2xsbitGM1puNkM2NVNxdmMyTGUy?=
 =?utf-8?B?MHFiWkx2VVljU0drSjlHdTlIYURNcDMwc0VjaGYxKy9mU29hY1FOMktDTDJk?=
 =?utf-8?B?ZHZoS2ZjVGF0cE05MnEvL1d2Y0xwV1FBcW5na3NxalV2N0pmUXp1WnJQS2JI?=
 =?utf-8?B?L2Z5UXJ5bFRVZ2hOajg0QmI0dURsdkNTbURUTTdBUjZ5UWRKZlZ2d3ZuQVJG?=
 =?utf-8?B?Mm1FSDlqcTNPU0RWQ3VlZisyT1BwUE1KRG5Zejg2Qk1QYWFuN1RWS0MxZ25J?=
 =?utf-8?B?ajgwcXVPZFlReklyajRlU1NCQitxbXBudTFUdGtieHBqTVBISHN4SEY3MUJi?=
 =?utf-8?B?VTMzcnRFa2FHZmlpNnBsdE00bllFVWxDYnBPZkQ2M3BPUm5qaW9sa2tudEZE?=
 =?utf-8?B?U0pmV052N2JSamt3aG9MdzNuMjVKNVdWbHRwRUVOT1BsaUdZLzEwbzFwbnVV?=
 =?utf-8?B?TEtmaWdjVkJKeEN5WGtLYkZZNldyZk1aYnllaVMySkt0V09iU0RkSU9UdWN4?=
 =?utf-8?B?YmJaMW9nbk1KWEVLbS84WTNuM2RSV3dLRnE3MU5TdGVieFNERm04R3owZk01?=
 =?utf-8?B?QWpzM0pQa0F3N2NGZWY2T3F1cnA2Z0dnWmZINVp0bFQvbXZpa3JBOG1DRjB5?=
 =?utf-8?B?c3ExeXVtWk96dVM3cG9oZGhOdWdueGtzWDlOT0IzZ3BRb0xUcm9Wb3RZMEJF?=
 =?utf-8?B?SkdxRVd4eDhMak9aUmFjMG9oM3JQOVcrQU56QjRqc0JVY0lwNGNzK3l3V0ZZ?=
 =?utf-8?B?Y1lFK1ZoNmdhSDVxTW5jbVl6akJHa1FzdnlRTTZqMW14TXJJN0M5ck8vdFdz?=
 =?utf-8?B?NnZvRVQ4UzkwT2psaG5xSmpYOUNlSm1zR3FBNi9HTC9kOHBUd2lCeTR4eTNX?=
 =?utf-8?B?QkpSQUFsalBoWFB2WjNRU0M5UzZybVFlQWQraW4xcVZkTHEyWGZTTU0vL0kw?=
 =?utf-8?Q?2mnlaAdZfN2SMSm8eLYhfkWnC1U48P54RaLeL?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 225363e6-534c-4f94-6e4e-08df67ab2a55
X-MS-Exchange-CrossTenant-AuthSource: AM8PR04MB7874.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Jan 2027 02:01:35.8744 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: pyU4F/uNO/MBglf4q0Wk8SNu+uXwHG+mjzAYe02oj/cbxv19IcHIl1C7VV5r8APDE2ZY7Ey+QNaPwvrTy+PDXaNEzCQHpU7KM6AojwWKsaXqz1MRHiC//1T9r3rwTV7f
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR04MB12607
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FORGED_SPF_HELO,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	T_SPF_PERMERROR,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Peng Fan <peng.fan@nxp.com>

Use FRAMEPOINTER to retain AArch64 frame records. Provide dump_stack()
and a stacktrace command, and start exception traces at the saved ELR.
Print linked addresses for use with addr2line.

Limit unwinding to the relocated main stack and stop on bad frame
records. Clear the saved link register at the final branch to
board_init_r so an earlier startup call is not mistaken for its caller.

Signed-off-by: Peng Fan <peng.fan@nxp.com>
---
 arch/arm/config.mk               |  5 +++
 arch/arm/include/asm/ptrace.h    |  1 +
 arch/arm/lib/Makefile            |  3 ++
 arch/arm/lib/crt0_64.S           |  3 ++
 arch/arm/lib/interrupts_64.c     |  2 +
 arch/arm/lib/stacktrace.c        | 81 ++++++++++++++++++++++++++++++++++++++++
 cmd/arm/Makefile                 |  1 +
 cmd/arm/stacktrace.c             | 14 +++++++
 doc/usage/cmd/stacktrace.rst     | 37 ++++++++++++++++++
 include/dump_stack.h             | 18 +++++++++
 include/linux/compat.h           |  2 +-
 test/py/tests/test_stacktrace.py | 33 ++++++++++++++++
 12 files changed, 199 insertions(+), 1 deletion(-)

diff --git a/arch/arm/config.mk b/arch/arm/config.mk
index 6bbc7df3e5e..d65a5bf1f9a 100644
--- a/arch/arm/config.mk
+++ b/arch/arm/config.mk
@@ -27,6 +27,11 @@ ifeq ($(CONFIG_ARM64),y)
 PLATFORM_RELFLAGS += $(call cc-option,-mgeneral-regs-only)
 endif
 
+ifeq ($(CONFIG_FRAMEPOINTER)$(CONFIG_XPL_BUILD),y)
+PLATFORM_RELFLAGS += -fno-omit-frame-pointer -mno-omit-leaf-frame-pointer \
+		     -fno-optimize-sibling-calls
+endif
+
 # LLVM support
 LLVM_RELFLAGS		:= $(call cc-option,-mllvm,)
 PLATFORM_CPPFLAGS += -D__ARM__
diff --git a/arch/arm/include/asm/ptrace.h b/arch/arm/include/asm/ptrace.h
index a836f6cc60d..357ecb872fc 100644
--- a/arch/arm/include/asm/ptrace.h
+++ b/arch/arm/include/asm/ptrace.h
@@ -22,6 +22,7 @@
 
 #ifdef __KERNEL__
 extern void show_regs(struct pt_regs *);
+void dump_exception_stack(const struct pt_regs *regs);
 
 #define predicate(x)	(x & 0xf0000000)
 #define PREDICATE_ALWAYS	0xe0000000
diff --git a/arch/arm/lib/Makefile b/arch/arm/lib/Makefile
index 7b60cecbd49..0bf40df991d 100644
--- a/arch/arm/lib/Makefile
+++ b/arch/arm/lib/Makefile
@@ -72,6 +72,9 @@ endif
 obj-$(CONFIG_DRIVER_GICV2)	+= gic-v2.o
 obj-$(CONFIG_GIC_V3_ITS)	+= gic-v3-its.o
 obj-y	+= interrupts_64.o
+ifndef CONFIG_XPL_BUILD
+obj-$(CONFIG_FRAMEPOINTER) += stacktrace.o
+endif
 else
 obj-y	+= interrupts.o
 endif
diff --git a/arch/arm/lib/crt0_64.S b/arch/arm/lib/crt0_64.S
index b982b2d7a3f..cadcd3c16b3 100644
--- a/arch/arm/lib/crt0_64.S
+++ b/arch/arm/lib/crt0_64.S
@@ -171,6 +171,9 @@ clear_loop:
 	mov	x0, x18				/* gd_t */
 	ldr	x1, [x18, #GD_RELOCADDR]	/* dest_addr */
 	mov	x29, 0				/* frame pointer */
+#if !defined(CONFIG_XPL_BUILD) && CONFIG_IS_ENABLED(FRAMEPOINTER)
+	mov	x30, xzr			/* board_init_r has no caller */
+#endif
 	b	board_init_r			/* PC relative jump */
 
 	/* NOTREACHED - board_init_r() does not return */
diff --git a/arch/arm/lib/interrupts_64.c b/arch/arm/lib/interrupts_64.c
index b3024ba514e..fb7c613fa5b 100644
--- a/arch/arm/lib/interrupts_64.c
+++ b/arch/arm/lib/interrupts_64.c
@@ -95,6 +95,8 @@ void show_regs(struct pt_regs *regs)
 		printf("x%-2d: %016lx x%-2d: %016lx\n",
 		       i, regs->regs[i], i+1, regs->regs[i+1]);
 	printf("\n");
+	if (!IS_ENABLED(CONFIG_XPL_BUILD) && CONFIG_IS_ENABLED(FRAMEPOINTER))
+		dump_exception_stack(regs);
 	dump_instr(regs);
 }
 
diff --git a/arch/arm/lib/stacktrace.c b/arch/arm/lib/stacktrace.c
new file mode 100644
index 00000000000..b7e1541eabe
--- /dev/null
+++ b/arch/arm/lib/stacktrace.c
@@ -0,0 +1,81 @@
+// SPDX-License-Identifier: GPL-2.0+
+
+#include <asm/global_data.h>
+#include <asm/ptrace.h>
+#include <asm/sections.h>
+#include <dump_stack.h>
+#include <linux/compiler.h>
+#include <linux/kernel.h>
+#include <stdio.h>
+
+DECLARE_GLOBAL_DATA_PTR;
+
+struct frame_record {
+	ulong fp;
+	ulong lr;
+};
+
+static bool print_stack_pc(ulong pc)
+{
+	ulong start = (ulong)__image_copy_start;
+
+	if (!IS_ALIGNED(pc, 4) || pc < start || pc >= (ulong)__text_end)
+		return false;
+
+	printf("  %016lx\n", pc - start + (ulong)CONFIG_TEXT_BASE);
+	return true;
+}
+
+static void unwind_stack(ulong sp, ulong fp)
+{
+	ulong top;
+	int depth;
+
+	if (!gd || !(gd->flags & GD_FLG_RELOC))
+		return;
+
+	top = gd->start_addr_sp;
+	if (sp > top || top - sp > CONFIG_STACK_SIZE)
+		return;
+
+	for (depth = 0; fp && depth < 32; depth++) {
+		const struct frame_record *frame = (const void *)fp;
+		ulong lr;
+
+		if (!IS_ALIGNED(fp, sizeof(ulong)) || fp < sp ||
+		    fp > top || top - fp < sizeof(*frame))
+			break;
+
+		lr = READ_ONCE(frame->lr);
+		/* AArch64 LR points to the instruction after the call. */
+		if (lr < 4 || !print_stack_pc(lr - 4))
+			break;
+
+		sp = fp + sizeof(*frame);
+		fp = READ_ONCE(frame->fp);
+	}
+}
+
+noinline void dump_stack(void)
+{
+	const struct frame_record *frame = __builtin_frame_address(0);
+	ulong lr = (ulong)__builtin_return_address(0);
+
+	puts("Call trace:\n");
+	if (lr >= 4 && print_stack_pc(lr - 4))
+		unwind_stack((ulong)(frame + 1), READ_ONCE(frame->fp));
+}
+
+void dump_exception_stack(const struct pt_regs *regs)
+{
+	ulong mode = regs->spsr & (PSR_MODE32_BIT | PSR_MODE_MASK);
+
+	puts("Call trace:\n");
+	if (!print_stack_pc(regs->elr))
+		return;
+
+	/* Only the SP_ELx vectors save state on the interrupted stack. */
+	if (mode == PSR_MODE_EL1h || mode == PSR_MODE_EL2h ||
+	    mode == PSR_MODE_EL3h)
+		unwind_stack((ulong)(regs + 1), regs->regs[29]);
+}
diff --git a/cmd/arm/Makefile b/cmd/arm/Makefile
index 94367dcb459..020a8ac77e0 100644
--- a/cmd/arm/Makefile
+++ b/cmd/arm/Makefile
@@ -2,6 +2,7 @@
 
 ifdef CONFIG_ARM64
 obj-$(CONFIG_CMD_EXCEPTION) += exception64.o
+obj-$(CONFIG_FRAMEPOINTER) += stacktrace.o
 else
 obj-$(CONFIG_CMD_EXCEPTION) += exception.o
 endif
diff --git a/cmd/arm/stacktrace.c b/cmd/arm/stacktrace.c
new file mode 100644
index 00000000000..e424735f79d
--- /dev/null
+++ b/cmd/arm/stacktrace.c
@@ -0,0 +1,14 @@
+// SPDX-License-Identifier: GPL-2.0+
+
+#include <command.h>
+#include <dump_stack.h>
+
+static int do_stacktrace(struct cmd_tbl *cmdtp, int flag, int argc,
+			 char *const argv[])
+{
+	dump_stack();
+
+	return CMD_RET_SUCCESS;
+}
+
+U_BOOT_CMD(stacktrace, 1, 1, do_stacktrace, "print the current call trace", "");
diff --git a/doc/usage/cmd/stacktrace.rst b/doc/usage/cmd/stacktrace.rst
new file mode 100644
index 00000000000..571dead3f10
--- /dev/null
+++ b/doc/usage/cmd/stacktrace.rst
@@ -0,0 +1,37 @@
+.. SPDX-License-Identifier: GPL-2.0+
+
+.. index::
+   single: stacktrace (command)
+
+stacktrace command
+==================
+
+Synopsis
+--------
+
+::
+
+    stacktrace
+
+Description
+-----------
+
+The ``stacktrace`` command prints the current U-Boot call trace, nearest
+caller first. With AArch64 stack traces enabled, exception handlers also
+print a trace starting at the faulting instruction. The subsequent
+addresses are call sites.
+
+The addresses are shown as linked, even after U-Boot has relocated.
+Use the matching, unstripped ``u-boot`` ELF to decode them, for example::
+
+    aarch64-linux-gnu-addr2line -f -i -e u-boot 0x0000000000012340
+
+Only U-Boot proper's relocated main stack is unwound. An early exception,
+another stack, or a damaged or missing frame record can limit the trace
+to its first address or leave it empty.
+
+Configuration
+-------------
+
+The command is available on AArch64 with ``CONFIG_FRAMEPOINTER``
+enabled. C code can use ``dump_stack()`` from ``<dump_stack.h>``.
diff --git a/include/dump_stack.h b/include/dump_stack.h
new file mode 100644
index 00000000000..883c9d71dcd
--- /dev/null
+++ b/include/dump_stack.h
@@ -0,0 +1,18 @@
+/* SPDX-License-Identifier: GPL-2.0+ */
+#ifndef __DUMP_STACK_H
+#define __DUMP_STACK_H
+
+#include <linux/kconfig.h>
+
+#if defined(CONFIG_ARM64) && !defined(CONFIG_XPL_BUILD) && CONFIG_IS_ENABLED(FRAMEPOINTER)
+/**
+ * dump_stack() - Print the current U-Boot call trace
+ */
+void dump_stack(void);
+#else
+static inline void dump_stack(void)
+{
+}
+#endif
+
+#endif
diff --git a/include/linux/compat.h b/include/linux/compat.h
index d4ba4d0088a..0028c7f8324 100644
--- a/include/linux/compat.h
+++ b/include/linux/compat.h
@@ -3,6 +3,7 @@
 
 #include <console.h>
 #include <cyclic.h>
+#include <dump_stack.h>
 #include <log.h>
 #include <malloc.h>
 #include <time.h>
@@ -238,7 +239,6 @@ typedef unsigned long blkcnt_t;
 #define init_waitqueue_head(...)	do { } while (0)
 #define wait_event_interruptible(...)	0
 #define wake_up_interruptible(...)	do { } while (0)
-#define dump_stack(...)			do { } while (0)
 
 #define task_pid_nr(x)			0
 #define set_freezable(...)		do { } while (0)
diff --git a/test/py/tests/test_stacktrace.py b/test/py/tests/test_stacktrace.py
new file mode 100644
index 00000000000..d62102348e2
--- /dev/null
+++ b/test/py/tests/test_stacktrace.py
@@ -0,0 +1,33 @@
+# SPDX-License-Identifier: GPL-2.0+
+
+"""Test AArch64 stack traces from the shell and exception handler."""
+
+import re
+
+import pytest
+
+
+@pytest.mark.buildconfigspec('arm64')
+@pytest.mark.buildconfigspec('framepointer')
+def test_stacktrace(ubman):
+    """Check that the diagnostic command traces callers and returns."""
+    output = ubman.run_command('stacktrace').replace('\r', '')
+    assert re.search(r'Call trace:\n(?:  [0-9a-f]{16}(?:\n|$)){3,}', output)
+    assert ubman.run_command('echo stacktrace-ok') == 'stacktrace-ok'
+
+
+@pytest.mark.buildconfigspec('arm64')
+@pytest.mark.buildconfigspec('framepointer')
+@pytest.mark.buildconfigspec('cmd_exception')
+def test_stacktrace_exception(ubman):
+    """Check that an exception trace starts at the linked fault address."""
+    ubman.run_command('exception undefined', wait_for_prompt=False)
+    try:
+        ubman.wait_for('"Synchronous Abort" handler')
+        ubman.wait_for(re.compile(
+            r'elr: ([0-9a-f]{16}) lr : [0-9a-f]{16} \(reloc\)'
+            r'[\s\S]*?Call trace:\r*\n  \1\r*\n'
+            r'(?:  [0-9a-f]{16}\r*\n){2,}Code:'))
+        ubman.wait_for('Resetting CPU ...')
+    finally:
+        ubman.restart_uboot()

-- 
2.51.0

