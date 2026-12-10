Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94B78606A31D
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 14:23:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=cN3kgwp0;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=Scr8/KN6
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6579360AF4;
	Thu, 10 Dec 2026 14:23:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8c_1izMHWKPe; Thu, 10 Dec 2026 14:23:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7B66760AA4
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796912636;
	b=MF3UviuU3kdlGtMXC4DyE/OQStgUo81pGC3yIcHd9qFbwNySH3gWFwxmNsY7DatonCfG
	 e/mV1rSP4MQZQ1evaiMBxxzvUYjjNDsd0ic4+LWk1og2Ukd43BlDc8vtOosdu4ANo1ePt
	 MSkFMLL3cfT0gqZT5c/ynnBQ12SEWnHX4vnchWkzyi5o5WMf7rbeOzStAAiyMaYPGk6SF
	 U6CiiI7QcODhTh6yHbZ7xs9MSf4jQANHCMSUlYCqXHCDGGdmcIlorOjgWt80MfVJkcHDU
	 LkDLUZu3Q/WSZo3ZhCXdeX538seHHda/WA27RWB6NU0mZpfJfWImt9X9QqBPdefadMw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796912636;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:Content-Transfer-Encoding:
	 Content-Type:X-ClientProxiedBy:X-Microsoft-Original-Message-ID:
	 MIME-Version:X-MS-Exchange-MessageSentRepresentingType:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:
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
	bh=m34brnQKzvHc6/OK99D5IqffycaxKW5VBXk+z+G4f2s=;
	b=TR1KF2MmawX1sW263ZCcVliRT9yajHSBeaKw9GzNWA+COFbtowThVwPVLtR5kCJgWD9e
	 RW90iJDJtNHcMKXxl8vC55tihKxymYYFg58KyYhcOfmrxKTFvhw4ZU3987eRJfp4M8EfI
	 a3I9zarWAqeIlt7rMeIJvdexpaAqAzAIWG3UDTZv1eiqulKrMfrqb7WHuCIMXfklOIzJ/
	 sZ1NE/r6mTV8c+LIOEW6/fTUuidFidh43aQ0veg4QgrX0JT7E4I9TUJkqCKAsCB4GM3lx
	 548kYhY3c+zm5GvsbkTkYDraQgJsi2liWyHCnu2LvlxyXKn4o+/cw8hfxd+pdI5EpUw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796912636;
	bh=m34brnQKzvHc6/OK99D5IqffycaxKW5VBXk+z+G4f2s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=cN3kgwp0/RiFZLyGS9nFMcy5hQIls9YmBEzsc32DdbuddMWlTcuo6zn7fQNY2uPPm
	 KcuY/2fmJW/Et4B15YtJocFkJtdvPI61QDeT3LQMuHdFxYDU477l5Kbdq+9aHZw94R
	 9KycBbY7knvB7KGh5nbLXrFV1mYd93REMhPrVUyr7CWikrHF7Z5u8DdwogT1pBEPSL
	 C9XTefJvjveJCwtVY0MDpJshKBbv61ZmGrLbT1q+ZrA7pQzHBvSPqQ42u6Yt69qm4p
	 OQYAkX5uYGH5DQCXqhCfut7S7SuQ9ziilgZwkZZdZpaKQ+8Kdt51jnIgAQyY2xsaUh
	 2e8EuNtUhuJwQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7B66760AA4;
	Thu, 10 Dec 2026 14:23:56 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id BD69F762
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 09:30:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id A9D5B81F70
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 09:30:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UsDabdHuTrF0 for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 09:30:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org AEA4F81F5D
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:d405::1"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:d405::1;
 helo=tyvp286cu001.outbound.protection.outlook.com;
 envelope-from=zhang_jia_ming@outlook.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256
 header.s=selector1 header.b=Scr8/KN6
Received: from TYVP286CU001.outbound.protection.outlook.com
 (mail-japaneastazolkn190110001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:d405::1])
 by smtp1.osuosl.org (Postfix) with ESMTPS id AEA4F81F5D
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 09:30:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=m34brnQKzvHc6/OK99D5IqffycaxKW5VBXk+z+G4f2s=;
 b=Scr8/KN6StdK18QxrH7quOWqX0a2NY+KkedWjrNnEnXa4HWhH2KAdehk1sgr6ELm+umgEEG2EL/UHbEVEJfS7CM8IKW+uYX/BicPC+66UL4qi7EHzDLh5yOWuo+Bo/hKDp5RtrCKhQZDFP8SDfq1wEB90My1+DJUqMicd/K3nxd+w9iNwXr3wO0+GeJw3D7R8tWEFmXEbMLNXBu7K0ncebFMxlsNQGkhl2rIAOalftfUcwnvj1CEeZrqFngnUMAHkinmN8UQMPQn6N0AGQY4S1J+E2pKm9vWW2ES/CyjTQU9j3uX5ZEHk/JutS1/ohoo2w+1VSLRytGKH/hsaFIDyQ==
Received: from OS9PR01MB15774.jpnprd01.prod.outlook.com
 (2603:1096:604:3d5::14) by TY4PR01MB332499.jpnprd01.prod.outlook.com
 (2603:1096:403:702::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 09:30:04 +0000
Received: from OS9PR01MB15774.jpnprd01.prod.outlook.com
 ([fe80::4040:98ed:caae:d514]) by OS9PR01MB15774.jpnprd01.prod.outlook.com
 ([fe80::4040:98ed:caae:d514%5]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 09:30:04 +0000
From: zjm54321 <zhang_jia_ming@outlook.com>
To: u-boot@lists.u-boot-project.org
Cc: Massimo Pegorer <massimo.pegorer+oss@gmail.com>,
 Quentin Schulz <u-boot@0leil.net>, Tom Rini <trini@konsulko.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Lukasz Majewski <lukma@nabladev.com>,
 Kever Yang <kever.yang@rock-chips.com>,
 zjm54321 <zhang_jia_ming@outlook.com>
Subject: [PATCH v2 0/4] rockchip: rk3308: USB Maskrom, clock,
 and global reset fixes
Date: Thu, 10 Dec 2026 09:29:50 +0000
Message-ID: <OS9PR01MB15774348DD5A1374C5BF66B25C9542@OS9PR01MB15774.jpnprd01.prod.outlook.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <TY4PR01MB1577709B08E0BD871323F505BC9562@TY4PR01MB15777.jpnprd01.prod.outlook.com>
References: <TY4PR01MB1577709B08E0BD871323F505BC9562@TY4PR01MB15777.jpnprd01.prod.outlook.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TP0P295CA0050.TWNP295.PROD.OUTLOOK.COM (2603:1096:910:3::6)
 To OS9PR01MB15774.jpnprd01.prod.outlook.com
 (2603:1096:604:3d5::14)
X-Microsoft-Original-Message-ID: <20261210092954.158427-1-zhang_jia_ming@outlook.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OS9PR01MB15774:EE_|TY4PR01MB332499:EE_
X-MS-Office365-Filtering-Correlation-Id: 7946bf4c-f0d6-4dcf-64d4-08df56a02b47
X-Microsoft-Antispam: BCL:0;
 ARA:14566002|25010399006|8060799015|19110799012|8022599003|37011999003|260925184616899003|24021099003|12121999013|23021999003|15080799012|5072599009|41001999006|21061999006|1602099012|10035399007|3071699003|4302099013|3412199025|440099028|26104999009|1710799026;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?OEX2wJ7xItaGgtpXXSzz39FvGN/AkfwbleORrSbUmoLjxkbu+ZFhTPETwfoF?=
 =?us-ascii?Q?tuoAENMuJ6dMoMI+T2cXE5j1Hn7iUTcjRa+I/3iIcfva3KRjHranrZAGUlY5?=
 =?us-ascii?Q?q8PyOtP7axA0zeqIt654If3Gni4nLTyGziGTe4QxsWjrZ4dEmQC4PPUoogdK?=
 =?us-ascii?Q?EsJTYQqwEjoxNFBS3ZHdtZhYgQn2HhOYgrPoy8rrg/bnX2DKo3GmKiInaiTB?=
 =?us-ascii?Q?XP4Ei/jaB+4l3qHAcWibz3ug8+ovX6HE7PQtWveyoJgK7e8+6mbdqhyUejok?=
 =?us-ascii?Q?yZVjkzbHi4cF6TfLl2Y21cAVdkh7JjB15WIAUhpIsb23Dc5sRdnU6apTUsC+?=
 =?us-ascii?Q?x5epTHZ4ma1m1fHkT4RL2HObUFOXB0pdwz4Xd0QW7cFx9bRcufjGo6ZbZt9M?=
 =?us-ascii?Q?DLOdguuQUbITb8tovNDwIz5iIRLhmSjVom3Yaykc7IcKubwLU97ZQXCR5MMd?=
 =?us-ascii?Q?5nlErleqDFpofUiBjM2nwc0dLnSupaN1R1MnBYDPJeg1C8521/zGeooJHjvI?=
 =?us-ascii?Q?kw/OTZI+unCZVGtLBIKG9kW98R9Fw5u1bGRGM9GfQwOFhdznkUuHk0BCsiQK?=
 =?us-ascii?Q?mSbUqquKC3g+Jf74E2vBq3e+qtmM4js+pbuZDf5LiSrx+ZFi1UZk74EU1RvW?=
 =?us-ascii?Q?iWqZ7TSgT7jTHxnvOLihZ22RgqZ/8I/wyF5AO4yi2fcfSJI7r3eGnF9fyEca?=
 =?us-ascii?Q?IqWnms6vQHmFPVyaQF6mY0mTGlwk5RBAuVdMCTpyhSuBtsGW33lfzkLr5ofX?=
 =?us-ascii?Q?MjG6ndQOAVSbnXGd3xnzbr2rqqSaaxRQ7Qg4cPJRYPLsKjIhAVhFInH8xAiq?=
 =?us-ascii?Q?PrMDmczUw7Jyok+CPUyDTyYtMn8bqUys/mVrsV6M+BeUv9HlNfdEGppCDNgH?=
 =?us-ascii?Q?+F3rPc1kjR6dYXh+1w4edDXxlKrVgW1IoyTsKUy82YSN2HgU44mlzUscJdZ3?=
 =?us-ascii?Q?2OtLMGY0gjsFuSI9WfTC5edUBAjaxari79ul2MTN6wApAi0ezOmUdeHc5cuQ?=
 =?us-ascii?Q?iicXwXIDQrqBO82ydX7NDlC2DIh0gU7Myo+lxACIXtHttTvAmgm73wRUxSVy?=
 =?us-ascii?Q?qnYgylA8gnreOfmnDmCZqW1FD1HO8kpb9+yyLmxpOEMI5tQ2ec3/1LIuCFhH?=
 =?us-ascii?Q?EaV/PYKhGS8C?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?MP+2zOLHvkaTcxHeDOXAXD3flHu45FSxVneMWIjG+Ecicdv6a35gtIGt+2k9?=
 =?us-ascii?Q?UhHjH3NeV+t5LLyh4eGXx7oTRBN6UHq/R9Cvtz3mtFj4CAw/AFOPIikjNv66?=
 =?us-ascii?Q?CKCnyTmEBF0/4iSn1UUZgLrFSk9O+8IgJF2009VIdQW/MKwwEztPPuV2aUMW?=
 =?us-ascii?Q?L8Uyw4O8T7gg7V5dYjuGn45SjHQy7HG2ryZoVauBznFMc2EiYGmXVuT/jqRP?=
 =?us-ascii?Q?hrCGVMNu41QYS+8Ygn8QyQzvSmrwAvRy58nzDw33BTwa3z9Vtpb5I9oPgy9W?=
 =?us-ascii?Q?EdyZGJSO+dZiR3r+2LpqtwIDNfdBcSxZrY9rubNnuYGCjIWSN55SCUP45tw5?=
 =?us-ascii?Q?KR4IoOaKCunlXEYCZy7Hh9jseIa7HSfP5UkdGAi0OSBUbG1GRCOwJz4L2fNq?=
 =?us-ascii?Q?ICBHpcchRGtYoVmZ12ET3/FnkjLvyPiJxTws+0H5cTteQlCcZxHKe5GBMkS0?=
 =?us-ascii?Q?X5++XljGRsKTYKow1Fu68LRAB7nbtdkhn+W8KQjA0FI9z6GZVvGxc+Aabe4a?=
 =?us-ascii?Q?N4MQPOcKT2lMWVkNjQUq7z91VLdyuR76HFDDOLTnuZLu5anLDPcIeu+UdYml?=
 =?us-ascii?Q?Q/tCWsBr0LVLGGFNJTgJQ0IwWW/md6446OigSYWKwdWFVMVE5YyNcpZr5lFe?=
 =?us-ascii?Q?yMrE9OHVGsnKNhFbd/6H6R/Z4FCNn0ywWShO+wmtExz4lzSQHgWK178AUGfP?=
 =?us-ascii?Q?UHtmXThZvCvn3qELD9OxHfdgr58t73M6jo8YhlbfOAO7wJwSMYev1nFWFukC?=
 =?us-ascii?Q?wJVH5W3waPx2mzDbnbCLiicDL0AuFXeVAU2FXbSDfymNqprv1EyACHcwHJVt?=
 =?us-ascii?Q?mETOaQw2bbYx8+v3RmiPe82NiI9OKUPSAkAHjDtAAMAN0h0O7tZsNocS7RhS?=
 =?us-ascii?Q?4Q94Jyth6jbge2futMMeBCYBgTLRExPH4SbEX0UihkS3YxccLqEY01LGBwW8?=
 =?us-ascii?Q?PxeW/s47K7Vk86fwROEtH3WVd8JQlqc2aWQkWVL1P41kzISyT3v/5UhW8Lsf?=
 =?us-ascii?Q?GR5OSJxTzJUn9NevuMZiF+eDMT/VHtRrcJjLgnOPHmgbxzrewopgdVKWYRsL?=
 =?us-ascii?Q?2rHUxoIuF/ZclnpDizPVNdMoGI5w8Rp7qmvvtp8jIPCuQopkM2iMH4SLHkES?=
 =?us-ascii?Q?r5kfQcD8ftKOk0c60YmfLcV6uF6IfTthZvujZdxmJPcnXYLA73U4GkuWTMk+?=
 =?us-ascii?Q?4MFYv3A95pXJSOrLUNHf5HT5Mdu4HEOkwqDAc7oM0IhF2/Ogijku1XSxfM8z?=
 =?us-ascii?Q?5Oee1XS3IdYVMUKlJouuWHaOP0YajN3LImUCIKW5y2T7cXcNKJEPsHTsrV4Q?=
 =?us-ascii?Q?MPVgWPk5AB7+4A6g+N6R4fJv2Cy/0z3SyuZ7e/VzTRcCVtE9SAIUOx3tkcrw?=
 =?us-ascii?Q?9djhhAVhD3aS/EdDdTLRl1rvuLElFe672LeNIE34MO+clnG/aTm8DtPUGrD7?=
 =?us-ascii?Q?fbitBjZovUazAfajQLq4hy0rPBaTbItYfqy0jffdK3YYJNOn5JUADA=3D=3D?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7946bf4c-f0d6-4dcf-64d4-08df56a02b47
X-MS-Exchange-CrossTenant-AuthSource: OS9PR01MB15774.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 09:30:04.3416 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY4PR01MB332499
X-Mailman-Approved-At: Thu, 10 Dec 2026 14:23:54 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series fixes the RK3308 VOP clock rate when VPLL1 is selected,
prevents a return to BootROM download mode after a USB boot, configures
watchdog and thermal shutdown to trigger a first global reset, and
retires the active BootROM USB interrupt at the start of SPL SoC
initialization. The IRQ cleanup leaves the GIC untouched when the USB
interrupt is not active.

Based on origin/main at ddb50d58ee013903c11cb9a8f066cfe0b845b842.
Previous version: https://patchwork.ozlabs.org/project/uboot/list/?series=538838

Changes in v2:
- Patch 1: Add Massimo Pegorer's Reviewed-by tag; code is unchanged.
- Patch 2: Following Massimo Pegorer's review, share the BootROM
  bootsource decoder between SPL and TPL in spl_common.c, guard the SRAM
  read with CFG_IRAM_BASE, and use the shared USB check in bootrom.c.
- Patch 3: Use named WDT and TSADC reset masks and values in the RK3308
  CRU header and drop the redundant comment, following Massimo Pegorer's
  suggestion.
- Patch 4: Following Massimo Pegorer's review, move the GIC base addresses
  to rk3308_common.h and call the static IRQ cleanup helper at the start
  of SPL arch_cpu_init(), without a shared SPL hook or a redundant SPL
  build check. Update the commit message to match.
- Rebase onto the above origin/main commit.

zjm54321 (4):
  clk: rockchip: rk3308: Fix VPLL1 parent rate in rk3308_vop_get_clk()
  rockchip: bootrom: Do not re-enter download mode when booted from USB
  rockchip: rk3308: Configure WDT and TSADC to trigger first global
    reset
  rockchip: rk3308: Retire active BootROM USB IRQ in SPL

 .../include/asm/arch-rockchip/cru_rk3308.h    | 10 ++++
 arch/arm/mach-rockchip/bootrom.c              |  2 +-
 arch/arm/mach-rockchip/rk3308/rk3308.c        | 46 +++++++++++++++++++
 arch/arm/mach-rockchip/spl.c                  | 16 -------
 arch/arm/mach-rockchip/spl_common.c           | 22 +++++++++
 drivers/clk/rockchip/clk_rk3308.c             |  2 +-
 include/configs/rk3308_common.h               |  3 ++
 7 files changed, 83 insertions(+), 18 deletions(-)

-- 
2.56.1
