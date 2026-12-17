Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50D4C606A329
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 13:32:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=YLiH4M7w;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=sXQ+/Zg2
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id EB2654110D;
	Thu, 17 Dec 2026 13:32:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 11G_DhBB4lh3; Thu, 17 Dec 2026 13:32:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6CB8A410F5
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797514367;
	b=jrFEGpKcBj86gePObABsesFLvM2qRB94ioUZzDgegvbBx2GGQCfujDcMhVqSESLao2b1
	 3UPM/0N7upcGY1XKRjfPcJuRc6htCJ7gjZ/aLe0l0eLRRwBR35/GxeKEYtbbQGv++YXsg
	 /bMkQVCSUxWIJs640HVkct9QGNHvVuNqSeyHJqVq2PCPeW4iR4sNwPyCSLY3nfqtVbsih
	 8VbOjsmQKDSBzcH5xfVIH72BA4Hya4SwcddQ21tcWi9FVXvSQz/6FEI5qJ6Z1bNSMOK1S
	 cZzFuhTQTXgjzmCCuFN1DUKc/5XZMQDgKF1KeCh/y0u+48w/M4IxgqgXWH1CWpWX7KQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797514367;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:Content-Type:X-Mailer:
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=QPqrby8nLFQMGAApeXlKDFawwTlpmSpffPytIla/yuw=;
	b=RIzjM7XDE7/10shvWWqM7EXHEtoMy6GNbe8XTVhyE6cb+2BCAlDyW+aOgAyMvd2NWqPc
	 Oo0nANaAPyUYOZaChj91Z9s07Tv6q5Y2KmoZKE6d6DBmQhvwXqa951X9Ua0t1yjI7lL9J
	 CYWjbLMPLAE0h4RMydubtTMI/k8V7syg/RsvysMsX70gR32y62HNDLQ381ONVAob51gU7
	 i8f4ieIoCAvspUpFfe9LALJ3EqItQaHQ3jBh0b0xwyUIJp4p99nPg8d/NycsaN5uh1k66
	 QqvHVQ+hi2Y8UNVADqcDWPnsKDevV0kvQzerAKXqeOeYGibujj2dhxwLjG5lL5btHtA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797514367;
	bh=QPqrby8nLFQMGAApeXlKDFawwTlpmSpffPytIla/yuw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=YLiH4M7wFgWzDtK+fI4ioKVAZJ59wx/WMt8BTW08SJxueFhw4q1gbRmOlsz032Suv
	 Z7kEfcOwomYep56zX1DrjhI6QDVjazyPAGcB2GMByXdy/NwIzXmHZW5oCbqiJ/dzsy
	 6GkOFjEzLkR6X8dUO8p78vZ+wpt5J6yJGMsRLkf3xmrTygK+URo8ePVKXRw6r560ge
	 WzZ2EJ9+D+8lh2mbcnHtA2jvbIlrNu7hETssnjGEb1xHvZEyWPdLPqjSfnRxql2bOp
	 x0qvawsZL8a84CEVVTYChc2E+D6XmiMAxn2UB0bLuRYAezSOnBtCLIpHM+OD38JMTD
	 zw9h79DCxrMvA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6CB8A410F5;
	Thu, 17 Dec 2026 13:32:47 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id CE607F3
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 03:50:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id B1AFC81E82
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 03:50:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fA2oqJMY7fuv for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 03:50:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1CE7981F1D
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:d002::"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:111:f403:d002::;
 helo=mw6pr02cu001.outbound.protection.outlook.com;
 envelope-from=andres.cera@hotmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256
 header.s=selector1 header.b=sXQ+/Zg2
Received: from MW6PR02CU001.outbound.protection.outlook.com
 (mail-westus2azolkn190120000.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:d002::])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 1CE7981F1D
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 03:50:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QPqrby8nLFQMGAApeXlKDFawwTlpmSpffPytIla/yuw=;
 b=sXQ+/Zg2hHUtoGIheS5AICfhuQayZlGELzCnZ+zhmAbt1OdFnd/7dbsqdrTZhpjxp/iZT0F3vmPjtLvIBm/P6iLzjnOlruyDdwIwZb4NFTrhl53UIp7UaQmJjMztnEiqutkj6wJH7bHecFdCnWkBeEA6Xj/ULfIHKU7AkvzR3uSTzYrJkReeRhV4R9Rf/F3/KysS7GQ50c4BHdOqRp/Fwe8yKbQ2vw4Epyyho4LTQLZKuHdBkt/MYblvbjW1Os/nugGaECxpqUP42OOYQtBWCdDjbi8rl3B3O6J9Rc910qAzJPNKS4L+mFTBdCnXWbC7iFhaeEvwjex3O3JPxcbSrA==
Received: from BL0PR07MB4132.namprd07.prod.outlook.com (2603:10b6:207:4e::18)
 by BL4PR07MB10449.namprd07.prod.outlook.com (2603:10b6:208:4e4::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 03:50:48 +0000
Received: from BL0PR07MB4132.namprd07.prod.outlook.com
 ([fe80::5e1d:b6c6:8df0:42aa]) by BL0PR07MB4132.namprd07.prod.outlook.com
 ([fe80::5e1d:b6c6:8df0:42aa%6]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 03:50:46 +0000
From: Andres Cera <Andres.cera@hotmail.com>
To: u-boot@lists.u-boot-project.org
Cc: Sebastian Reichel <sebastian.reichel@collabora.com>,
 Marek Vasut <marek.vasut+usb@mailbox.org>, Tom Rini <trini@konsulko.com>,
 Peng Fan <peng.fan@nxp.com>, Andres Cera <Andres.cera@hotmail.com>
Subject: [PATCH 3/3] usb: tcpm: Do not run the state machine from within itself
Date: Wed, 16 Dec 2026 22:50:37 -0500
Message-ID: <BL0PR07MB4132A323017E3C0EACBFDCD4FB5D2@BL0PR07MB4132.namprd07.prod.outlook.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <BL0PR07MB4132C1A0A1BF2CB89289D386FB5D2@BL0PR07MB4132.namprd07.prod.outlook.com>
References: <BL0PR07MB4132C1A0A1BF2CB89289D386FB5D2@BL0PR07MB4132.namprd07.prod.outlook.com>
Content-Type: text/plain; charset="utf-8"
X-Mailer: b4 0.16.0
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: QR2P297CA0003.MEXP297.PROD.OUTLOOK.COM
 (2603:10b6:3d0:6a::20) To BL0PR07MB4132.namprd07.prod.outlook.com
 (2603:10b6:207:4e::18)
X-Microsoft-Original-Message-ID: <20261217035037.2148466-4-Andres.cera@hotmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL0PR07MB4132:EE_|BL4PR07MB10449:EE_
X-MS-Office365-Filtering-Correlation-Id: 1d26e2c9-0564-4182-86e6-08df5bf0eea3
X-Microsoft-Antispam: BCL:0;
 ARA:14566002|41001999006|24021099003|8060799015|25010399006|260925184616899003|13031999006|19110799012|51005399006|5072599009|12121999013|23021999003|15080799012|25031999004|6090799003|40105399003|3412199025|440099028|1710799026;
X-Microsoft-Antispam-Message-Info: =?utf-8?B?TUwzNHlPTS9aZm9ZR2JyTFRhUlRQelJaNWpRUjNiMGEwQVJ3WU4xN0lFQ0hC?=
 =?utf-8?B?T0ZKNS9oOFI5cjNQVS82QThsa2xZN3JSZmZyelRuUmNzMVRQZEc1dnRsS0Vy?=
 =?utf-8?B?U1M2UnVZTXFjTG5qVk05SklmNitHWWx4YVRybFF0RzVBckxVOGhyRzFPR2dP?=
 =?utf-8?B?MEhkYnVtZE4yRVRzbkFaeURVcFM3aXZZSDYzUENSYzkzRU43S3cxYmNOUWJa?=
 =?utf-8?B?THN1ejFaTlpBNlpJTys3bDlmTjVxYXQzMGw5VVgwazlRVVlYcCtrWWo2NXly?=
 =?utf-8?B?bllPdUFLcEVaaXZ3R2g5dFJ2QW5QallWSElVcXo0alV0aFVOVlFSWkpYOEZx?=
 =?utf-8?B?SGQ0Tjdyc210S3ArMjVsclVjcnBlc3ZxRjMwV1ZrYzgyL1k0bXRNd2FqZ3RL?=
 =?utf-8?B?RldkdGhsTC9hbEEvNUpHQ0RmTWwyL3M0aGVUZE9mQlRzNmJ5WEpzNk9vbXBo?=
 =?utf-8?B?WlVyWnJad0lXVmJESjlMVENLWnY5eUlVNWVsdUs5VHVmeUUwejh1VVV5Zys2?=
 =?utf-8?B?dmRFMU9EM1VqSitGaGh4RVY4NHR5MWU4MGZNSUNvemtSM3lMeVJ6djJBR0hH?=
 =?utf-8?B?RjhQWVArS05ER1hhVzVya24rK1k0ZXJOKy9KbSt0N3lWYllTSEQxVkNqa0ww?=
 =?utf-8?B?dUNtSm12T1Noc1JtQjRzSXdmYk9IbUo0S3dmeEVKVzhFUk9wZ2ZBNmJXK3Vw?=
 =?utf-8?B?YVVuWk54cmxHN2ltTmVzcWpQbkNDczFFUjZ1ZlRCay85amcrTmFlOThvajkx?=
 =?utf-8?B?aGR0aTNpSFRNdVBNZUZSaEFkcmRTbDFiQm1OYWV3YmdFbGZ5SnkvbklHdEs2?=
 =?utf-8?B?RVhYSXpab25LTjAzQ2UwMkprOHY1aDNJbytoSFFWUzBRZStzS3VEcEQ0dWJ4?=
 =?utf-8?B?NXFXL0tzZHl6NXI3NlNZV2Y5SWhrTTZwYldRdmFpdTQ2RDZ5REkxUzBKQXQ5?=
 =?utf-8?B?czdZRXZEWEtoakVTM2VKbU5WUnRDc0NwSTlIMk1TQlN2cCtpOWtBUXVCWEpW?=
 =?utf-8?B?MDlzbHB1TUw4N1VMbU1lRWduUEFNK0JaTlRYTHBJZEJrUmFXZWtjWXJSdytB?=
 =?utf-8?B?UTJoNE9jME02am1GalJTYks3dXc1d2VvNFVpSEpLS0VyTDJaVktuT2xWMlNa?=
 =?utf-8?B?eGo4Q0lsTHdzQ3psTXFFTTI1ZHdoeTZKOFdMR0hXZGtLbm9nSnNIdGkyVjF5?=
 =?utf-8?B?M09zVUpiVDZDV0JpVVUrOGFyT2ZtdE9LeG9PSFlGdEIvaWxzM25Bay92UHA4?=
 =?utf-8?B?Q0VXUE8vN29yWkx0M0NEVnZGaXlXSlp1VWNCdjlidWJBWjVlTXdxN2cxSk0y?=
 =?utf-8?B?eUNONy9QdS9zbkRFWXRCNkJOSjhHYU1ic2RXbUpOTTd1SmNYdE5xaldoMmhC?=
 =?utf-8?B?M204bHBVcXVNSlJMNUwrOGtsTVpUNEUzZWdlWDlYWERJVmdkdEhFWTJ3OWg0?=
 =?utf-8?B?TnV2TzVRYlBwSkp6clN2S2ZDeWRYZGZNWW41bW9yWThXZStVWWVYMjFNVTVk?=
 =?utf-8?Q?px4YuTt+zUlCU0X2CQBpayiAy1X?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?TEI5ay9BNGVuQVhsTXVOekxBcEhyUngydjdXOXBCSm0xU0YxMWl4UzZzNmk2?=
 =?utf-8?B?STQ1V0YvZnBBUzZyNHZuUnJiaW1sMmxlRHhUdkJuNXE1OVQ5dHpYcHp3eU1p?=
 =?utf-8?B?czBoZGFIL1hycWtyd29pYVF2dWQzVTRtZEVBd3JSbzJpRmNpelJiZ3hDZVVP?=
 =?utf-8?B?MHZwV0FEaU93VjF4RkpDbUFLU3FSZ2hiV2NFc1NORGVhMnBuQXBYYTVFMlYy?=
 =?utf-8?B?eUZBUithQzdaZ0NoekFXMWwwNW5CRnBtcXhNb1NBMkhJWHdidHZzTzRnMDhS?=
 =?utf-8?B?bHRaVFhBclFSZW14UCt5RkdVc00vSVFGTUFIUWdMbkxjR082UVEvTmRXSUE0?=
 =?utf-8?B?eFcwSFg1Z2RKWVo2TmdaWE56cVZqbUJ2a1hVTHRuYXlLQ3pjOCtNS1RORC85?=
 =?utf-8?B?dzdHRThlNk1rK0hMRjcrMzdFQXJDcTNrV3FQdWdEaFE1QkRodHhGMXZ6RGVy?=
 =?utf-8?B?WitNUTl5QXFtVEFqVWpXUGdpRHp6NkRyeHZiOUxuajhuYURoQWV2V2J4TXlj?=
 =?utf-8?B?YmVDbks5cEJiMWYyVnI4Vi9LZDN2RkFiMGhWRVFTTGE5L1RZQVcvUGYvTkdQ?=
 =?utf-8?B?WW5xb0Z0eFczbjJkcHlKbTJmZ1lvdGZ0NVBhNHJ5RkZ2Si8zNW9WcGNlNjE5?=
 =?utf-8?B?b1B4VnJEcllPR09jaXB0NHBnSEM4L2ljL3dNeUZTTTA2SmVMdFFKNWYvRkFN?=
 =?utf-8?B?TENiTW1rcnBSOUl1SUMwbnRvVWlXTTVhRmIrby9Bd2s0dGRyeHNVeHN1b1J0?=
 =?utf-8?B?a25YdGhhbkZnNkpoanZlanhrTlpoSlh4bS9WYXhUOWo4b1hmQko0a3dUd1Jj?=
 =?utf-8?B?UEw3eEFEbzVwNlF1eUQzSmsxejV4TG41dlkzQTJjOUcvZnNFZnFkL0NQWGJ1?=
 =?utf-8?B?NlFJMVNMdEcrWnRwQUZ2N3NxUXhrZjFUWVoxS3dsaHAvK296UCt4VnhuMWx6?=
 =?utf-8?B?U3FVYVYzdVgwOTRROXZWQWw3YW1PQzd2LzMvQWQ2MUduTDlCbkV6b1ZHc1dQ?=
 =?utf-8?B?TXltVENSMEllcWZDZkt0WWJOQS9KdEZmN2xrSVZMMjErbHVRZU9MRjhZQkYz?=
 =?utf-8?B?dG9yQlNqR3AxL1YzN2xXR0hnWWJDcEdxVndVUTdMNXZ1SmhuVVNlL0FhK1Bn?=
 =?utf-8?B?eE8zOGZ3bTVHbWYvNGZLMmxBRXNHQ1A2VEl1YWtCektwVjN2YjNjRjUrUkdV?=
 =?utf-8?B?aUFPN0lGWHNsVno2WWFFRWtYR09iU3Z4SmZQYS9pQnozL0NTZVRrS28zbi9w?=
 =?utf-8?B?SzFFVDNzR3h0Ym1ETFY3ckZsWHljVW01SllQUzFUay9GQWlEZGdLdnUrV3NS?=
 =?utf-8?B?UWtlcW0ycTlvdytwTDdIWU9nUTg3MUNGZGl5WnR0MFM0ay9XbmJYOGVLMWRK?=
 =?utf-8?B?VW5ZdjhFajA0azdqS1dhMEF2VUQ2TmtwVUtub0gwZi9vbElPUXJjS0hCWjRV?=
 =?utf-8?B?UHlnSGJKS1NpNW5NM1ZmSjRmTHFEWmlwVlB1aE9xbTM1b2NualdyNUxUZ3Jk?=
 =?utf-8?B?WHBqcElMTWQwaVBhSkRNN0poSWNPeUQraXJoOStodHZjcnFwdVBsQ1BGWklz?=
 =?utf-8?B?bEpQcDdiS3VMUFYxcy9kcjJ5TDZkeXRacG9GMHgwTmV5cXJadnZNYldhcWdh?=
 =?utf-8?B?UU56c1ppYlZXVzJYRlcwUm5VQzJtajZrNWJzcFNubUtUYlkwNFoyaWdEeDlB?=
 =?utf-8?B?bklxTzVoUndoV1VLOGs0NXE3TjdPWElwSkQxNXhKTXR0WGFLekc2QTN2c0ZX?=
 =?utf-8?B?eTlYK2VJa1g2V3NuRndrYnZEVGVpQkUzeGlDeVUvRXJPYW1YRk1DV2s3eWM2?=
 =?utf-8?B?WjIxL1JGY1FWSG9ZYldmOGZIYnpKU0p5cElwSlFWWjFUQ1hvVlkyVU5SUmd4?=
 =?utf-8?Q?+RG6+3vSaQzQA?=
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-13ed7.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: 1d26e2c9-0564-4182-86e6-08df5bf0eea3
X-MS-Exchange-CrossTenant-AuthSource: BL0PR07MB4132.namprd07.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 03:50:46.8214 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL4PR07MB10449
X-Mailman-Approved-At: Thu, 17 Dec 2026 13:32:37 +0000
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

tcpm_queue_message() runs the state machine at once, and the transmit
wait runs delayed work after every poll. Both can happen while the
state machine is already running a state that waits for its own
message to be sent. The nested pass then starts a second transmission
before the first one completes, both waits share tx_complete, the
current state is entered again, and the nested pass clears
state_machine_running under the outer one.

Leave a queued message to the running pass, which sends it once the
current state returns, and run delayed work only from the polling
loop.

Signed-off-by: Andres Cera <Andres.cera@hotmail.com>
---
 drivers/usb/tcpm/tcpm.c | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/drivers/usb/tcpm/tcpm.c b/drivers/usb/tcpm/tcpm.c
index d6c0be82..fa7806eb 100644
--- a/drivers/usb/tcpm/tcpm.c
+++ b/drivers/usb/tcpm/tcpm.c
@@ -163,8 +163,6 @@ static enum typec_cc_status tcpm_rp_cc(struct tcpm_port *port)
 	return TYPEC_CC_RP_DEF;
 }
 
-static void tcpm_check_and_run_delayed_work(struct udevice *dev);
-
 static bool tcpm_transmit_helper(struct udevice *dev)
 {
 	const struct dm_tcpm_ops *drvops = dev_get_driver_ops(dev);
@@ -172,7 +170,6 @@ static bool tcpm_transmit_helper(struct udevice *dev)
 
 	drvops->poll_event(dev);
 	udelay(500);
-	tcpm_check_and_run_delayed_work(dev);
 	return port->tx_complete;
 }
 
@@ -481,7 +478,9 @@ static void tcpm_queue_message(struct udevice *dev,
 	struct tcpm_port *port = dev_get_uclass_plat(dev);
 
 	port->queued_message = message;
-	mod_tcpm_delayed_work(dev, 0);
+	/* A running state machine sends it when the current state returns. */
+	if (!port->state_machine_running)
+		mod_tcpm_delayed_work(dev, 0);
 }
 
 enum pdo_err {

-- 
2.56.1

