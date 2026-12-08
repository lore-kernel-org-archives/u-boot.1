Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DBF9606A31D
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 04:36:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Pwm0LDuH;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=iQipPFEP
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id DEF2A810D5;
	Tue,  8 Dec 2026 04:36:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id v7Cgf5mp__xJ; Tue,  8 Dec 2026 04:36:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 00D12810D0
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796704560;
	b=heaY13OV2fFum2Du51SCTaevDL0PxG3ecGwS9YMpoTGHFQ42+x1rwUc5oCYj86o7ME4m
	 KZgTTe6tew94SJQm5124FTa2Crgh5uED+M+CmexZ+z7jmKZbtyMc39Q6T+xU136U6xCl3
	 tCxR/VGnXHsIpZOR6G83DAOHqxRo94vKbdS1v5QAmwhTv1M/vLkHRareo+kTvh60siNPF
	 k/7Gcom3Wxr8J+BohA6wEJbxncbrvpQ51H0enruV1NNMRZqS5RqYt36SfJtJ0gpXoygfX
	 tVm+cF+/dhObyldyl6eCtdf4LIPmiL9g86gZZHGj3lz0KvBf3DfFjBGb20sn6bARFQA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796704560;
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
	bh=5+YnhKNP2KYmLGgBzq84vmisfIo6pQX2YaN716EBziM=;
	b=r4fdtt6f8lPZEGYl7fS8chp6tLC4x7yLl6KclT5zb7dFMtW/sivaSCoz7PGEPlh1/P8Q
	 YWG6ourw5N39Xg/WZoC//BEzGO1bCiNJPeRn/3nb6C8jMmcRdEIcaBme9Igd5fdX4RaKV
	 Pd/pjITvevZ4crhbRT7f+6vzFEDua1uJZ37k9cNdZMoSydvpC5kJ8JF9v+T+gFfkAjp6x
	 SBC3UuxIgFM4jcXorKpe5+ljZvuZYQMiVx6ybavBm69po5zO/b9pIUyZuq1vzb8OY6H6V
	 RB3ZfLFSMPRDmu4EM6aquDl83sJmAkYdlYMpFCkdd50RyCipfYBTUn5osTF8Th2KyfA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796704560;
	bh=5+YnhKNP2KYmLGgBzq84vmisfIo6pQX2YaN716EBziM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Pwm0LDuHJNe2mYxy4wSQH3c+AF/K4Z62che9k3xSx2IuA+UPCJV6FgkIb/Zs6pJMt
	 SD7KEkT3sUWIia+7am1U1wn67rHOrec3mKutYshNltasCdr47N/ZWPYavcrt7HStuH
	 BpNDdd7J1khLVpbrladbY40un8hDD0m5xBYD5qKofL2TqT/Zzrp+rpzVd7ABcPWiqa
	 HkAcKj24Bmioe+q7rK924gbtaiWyViIAdYaegE67O2tVXvEQAxnPHK31TvL7gC0ucK
	 XGww2qpLako5nlpELtQUhFf9z07eBvfJOA/aS2EOa1Y7w/dFaiv5tdecrA9zhFtvrH
	 58J3xF2bHINuw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 00D12810D0;
	Tue,  8 Dec 2026 04:35:59 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 8206695F
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 03:52:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 73BC860762
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 03:52:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id x98RMkC28vfI for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 03:52:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 72BF660600
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:d405::1"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:d405::1;
 helo=tyvp286cu001.outbound.protection.outlook.com;
 envelope-from=zhang_jia_ming@outlook.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256
 header.s=selector1 header.b=iQipPFEP
Received: from TYVP286CU001.outbound.protection.outlook.com
 (mail-japaneastazolkn190110001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:d405::1])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 72BF660600
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 03:52:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5+YnhKNP2KYmLGgBzq84vmisfIo6pQX2YaN716EBziM=;
 b=iQipPFEPk5GYpN//FDlCYhBf264tiQZGYRYVk6PMegu/NU7Tb1mTWy7C0K7aPRSh2p3GZKjxxIYJMk/Kb7Bawzra9VtjA49reMemKaFBZEzaTXJLsEhtcUN8pZ/bSspaTkl988XqQPBhg0FtDE8+WhkZHoee6kPBPqlBVc3sYp7FY7lhl1zUbO0jGU6vXO8BkTE/R9XTlSCq8NgRYbsEacdZksWVmMa05ACisr8ywyD+k03AQrRvmzzlcgj0xWHF+evWm7UOOhCIiwiIZt7buxbQNi8L0SeR47M1pRx1G4wm8Wj+2IsVcUlTjucU7SN3lS7wQXzc5NEs7fawf8MzFQ==
Received: from TY4PR01MB15777.jpnprd01.prod.outlook.com (2603:1096:405:2bb::8)
 by TY5PR01MB18594.jpnprd01.prod.outlook.com (2603:1096:405:3e4::5)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 03:52:47 +0000
Received: from TY4PR01MB15777.jpnprd01.prod.outlook.com
 ([fe80::b66b:6b47:9347:7b39]) by TY4PR01MB15777.jpnprd01.prod.outlook.com
 ([fe80::b66b:6b47:9347:7b39%6]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 03:52:47 +0000
From: zjm54321 <zhang_jia_ming@outlook.com>
To: u-boot@lists.u-boot-project.org
Cc: Quentin Schulz <u-boot@0leil.net>, Tom Rini <trini@konsulko.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Lukasz Majewski <lukma@nabladev.com>,
 Kever Yang <kever.yang@rock-chips.com>,
 zjm54321 <zhang_jia_ming@outlook.com>
Subject: [PATCH 2/4] rockchip: bootrom: Do not re-enter download mode when
 booted from USB
Date: Tue,  8 Dec 2026 03:52:18 +0000
Message-ID: <TY4PR01MB15777264501CBBF687215AFF1C9562@TY4PR01MB15777.jpnprd01.prod.outlook.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <TY4PR01MB1577709B08E0BD871323F505BC9562@TY4PR01MB15777.jpnprd01.prod.outlook.com>
References: <TY4PR01MB1577709B08E0BD871323F505BC9562@TY4PR01MB15777.jpnprd01.prod.outlook.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2PR01CA0003.apcprd01.prod.exchangelabs.com
 (2603:1096:4:191::16) To TY4PR01MB15777.jpnprd01.prod.outlook.com
 (2603:1096:405:2bb::8)
X-Microsoft-Original-Message-ID: <20261208035220.476628-3-zhang_jia_ming@outlook.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: TY4PR01MB15777:EE_|TY5PR01MB18594:EE_
X-MS-Office365-Filtering-Correlation-Id: 9bbd3b5a-e3a2-4c08-dd80-08df54deb8ab
X-Microsoft-Antispam: BCL:0;
 ARA:14566002|23021999003|37011999003|24021099003|12121999013|15080799012|19110799012|8060799015|260925184616899003|25010399006|5072599009|41001999006|51005399006|40105399003|12091999003|3412199025|440099028|26104999009|1710799026;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?fYeL0h1xap2m60gd6CPVO4dVmsJOTU8hROjjpUPct123fy7dfUYSe1NtJv8u?=
 =?us-ascii?Q?fzNZ9Qq4zo5+i96xoxtwzDpgXLEWFGMDVUE/Iab2xJvJv0Wbj+lAx0HexPB0?=
 =?us-ascii?Q?f9LBpy0cjamtXU9v3aQE1VJBj53aUwj1TayNJ6xQSq/ruk+egErKRzCxiJh4?=
 =?us-ascii?Q?93K6mamIivHvKTQsoIuyA4OogOeCnS4SE7BpF9Gw9mTfMJYPWwIZeB4ghMHb?=
 =?us-ascii?Q?x21xo/pE6T6DdzQYXDU8uXkJtPcqUd1Soti6Aq05kgy+i4LBDfhoeOqvjf+U?=
 =?us-ascii?Q?0lktTeCuogN0Pf6B612ETJcewOzWPIys2XPxPkXym6QsohL3RoQ6KGGudEXp?=
 =?us-ascii?Q?826UvcwaFTGavzS44MOX2qHBySg39hhLM+caa3rS9yNEQxKq6C4QZSOG3dJq?=
 =?us-ascii?Q?VQQ0Mj4cRd1t07a8m2rSwcD+l0Yylp4HmrGnokS8MrsvpR7pCWkid57y3G1k?=
 =?us-ascii?Q?aDQ645BO/reuk3YY2v4MG4RhgqXexRWBpZ5LxJrQK9MEzv96RHpSGzJs5qHp?=
 =?us-ascii?Q?hvRZL72tKsuklboKf9mZqyYCnYrQ10nc39mIbY6cqz5xUjTSmohbFdsU8bkb?=
 =?us-ascii?Q?OAkw5mZag2i/INPt/saWZmo6XipCoTLPUEE1Xv2B/Ao6cW/yiK1Xya6dqu30?=
 =?us-ascii?Q?maW2kNnVR9e8UMDegJpM5g7NaiKkWBsS8xJnYdPULDcF+qiru3U+7124fXHH?=
 =?us-ascii?Q?VGlzT2655qGwoTLtGWR8Fepk3T3orIZCiJPIAxihv0XFJCMb/HAjfGHg+ldz?=
 =?us-ascii?Q?8uHlAgBATxRUN3xeAxN9DaPVrC8Pa9vClJ0loqPzXvdaLHjc5VEl1e9y0n7h?=
 =?us-ascii?Q?u6UP00DLd2FvegbBG36wdCsVCxW27u0spif5FGQkCLjPCBp3+gG5u2/YBPh8?=
 =?us-ascii?Q?DQxxwCaLxSJ3XynHg1ffVv5W+CBTcjW4uc6EGTT7UxR1IArx8npv8vddpsSh?=
 =?us-ascii?Q?pv0ku/ZeyIhXp4YgVz7eDvsHLujAKDV960UlR5vyZTe3Ze6MVG33JVSw3aVE?=
 =?us-ascii?Q?2S4GNwAV2Nq+mze91x361TI86QlIBgj+QSbD/E9WoH7QyJFfLx4XUpkjKYid?=
 =?us-ascii?Q?pD2/SNZ7EzrkzHqerX5o4sbIRaqnVscgECZqb1L891tdU7bO06g=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?i/hwK22j8IleuVNEilTmYv4ZJ3ViNhKjRCXnD+guDMLrAc7eV0n7roThuc8I?=
 =?us-ascii?Q?j9ULT9lVjwCojgJ+mOkh22bwh0/rjTBwYyYUUGzOLQCxfWWnBLMFbQfaxhWS?=
 =?us-ascii?Q?tn5BI5ydiSbS982+0eiumVC77ZDZEqQWRhR4TjQBRMNzpGHo9kio8mylHd0N?=
 =?us-ascii?Q?Y/wJlcxGETxMMjQB6SCAtb+He4heiwe1jC+Ay0JMyjHE9CFgsOw/vO5h+P1k?=
 =?us-ascii?Q?xSV4GJBXu4PkJ5CC06ALbhvi6ght1WM+5GR9qTpf+moTDqAxDjQq0adG4M+7?=
 =?us-ascii?Q?AZL4XrvUTgQBaQB7WR2SCa+OP30P6PrliEGii6YVB/mF4jKTfAmumOMlmtXv?=
 =?us-ascii?Q?+GR+JRAfyBe3Ae2jYhlEUum+HAT59Hq+mBzLQM4RzymXsXcrBOEHP+uO2zoR?=
 =?us-ascii?Q?xjuqXiyR+3YqwJgXPBHCVwuvpF9sk59d9XDcdVYlmBFfodZIzvqOBwtusZok?=
 =?us-ascii?Q?58GHZ+eGa7vFhCDZM/32qlrNcQkNHkdsrC9PSgnIT+WN35QpPjd7Lx8xvLNe?=
 =?us-ascii?Q?rzxGUlUOT6Dm6vgsNNIxGal3pdjA4qiNxj1mg1dbr1EH9qPsHCQhf4D5aGVv?=
 =?us-ascii?Q?ntv/xCMBd+03GysuwWNc8svhMVJUrvhBbEAkPrDO1hb8A+FvNRz+cIM1Lq4K?=
 =?us-ascii?Q?VYS/K2NO2cJqEc8dTUtvtRBm5413bfZ3LBHBfmOuO8WIcvSltXcv3t7ozlvp?=
 =?us-ascii?Q?5mXGdO6DF4cSi0uD5EynHSdxcfOILA4PlveS8hPl4LjZbPnKvpjosILHRZzU?=
 =?us-ascii?Q?fDnaRetA1VqYqUuMywXT+02yVZqENlHzwpxqbiG39nAFDSfn1R72iOvLVFKF?=
 =?us-ascii?Q?CDU0mos3FxA9XHU00+pTpZg17tVrpBljfOnbb4Za/sQ9fQUtRB+Yl4GOei9G?=
 =?us-ascii?Q?9u5AxwE5knyXmdKl/IrA8aIOKCkeE976Buk4LXd4/ZuJY1XxiUkcSu5v0Kms?=
 =?us-ascii?Q?JY5dNyfu8/o2DVFwr34NvtiurTsTWqxTso5ExWuQli2mC37DN2oYdRlEnbG8?=
 =?us-ascii?Q?F7LKz9ALFkV9rCcd4Q4dIJaiPqi6GFfDxDP89DxIYDd5tsyye5pf7KCInEoo?=
 =?us-ascii?Q?7/etlo5vJhQ5eVVEi7G2PvEzyAAP4ljjF9tDd3XOT3rL4CfO1EVVqmeFOKGJ?=
 =?us-ascii?Q?P0VSSdA2CAJR1IJwtIR0YZ+5JYtDEa5IkZ5A9JLcKwRYHi2g6xhqlQNbqlQ2?=
 =?us-ascii?Q?cNAGGGeXbg+QpuiJmg35bfvLQkIJpIY+GtphQj573c6jhutKPAjtrUrD0LBM?=
 =?us-ascii?Q?HZKBGvBiqAjHiwwwAFfstQEguIhjTLuhkp+zDFF9fVpPuPUcgQTpx16z/OnA?=
 =?us-ascii?Q?43XhZojfpLwWPvvq2ByioWT4XaLRnO9RuvcRiWzlRtMhZoSEFxn93PnGug1O?=
 =?us-ascii?Q?Ldy47jBstwF6lP4JNjshdDWGAh4aJzbRG2eTetby8hbehuCB4QradnDSnTQI?=
 =?us-ascii?Q?OkdNfP5TXfM=3D?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9bbd3b5a-e3a2-4c08-dd80-08df54deb8ab
X-MS-Exchange-CrossTenant-AuthSource: TY4PR01MB15777.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 03:52:47.4822 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY5PR01MB18594
X-Mailman-Approved-At: Tue, 08 Dec 2026 04:35:49 +0000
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

When a board enters Maskrom download mode via warm reset (leaving
BOOT_BROM_DOWNLOAD set in CONFIG_ROCKCHIP_BOOT_MODE_REG) and an external
TPL does not clear that register, an SPL payload subsequently uploaded
over USB (0x0472) sees BOOT_BROM_DOWNLOAD in save_boot_params() and
immediately returns to BootROM download mode instead of continuing boot.

Clear CONFIG_ROCKCHIP_BOOT_MODE_REG as before, but skip returning to
BootROM download mode when the BootROM bootsource ID indicates the
current stage was already loaded over USB.

Signed-off-by: zjm54321 <zhang_jia_ming@outlook.com>
---
 arch/arm/mach-rockchip/bootrom.c | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/arch/arm/mach-rockchip/bootrom.c b/arch/arm/mach-rockchip/bootrom.c
index 1db38546..3e4ba962 100644
--- a/arch/arm/mach-rockchip/bootrom.c
+++ b/arch/arm/mach-rockchip/bootrom.c
@@ -3,6 +3,7 @@
  * Copyright (c) 2017 Google, Inc
  */
 
+#include <config.h>
 #include <hang.h>
 #include <setjmp.h>
 #include <asm/arch-rockchip/bootrom.h>
@@ -30,6 +31,17 @@ void back_to_bootrom(enum rockchip_bootrom_cmd brom_cmd)
 	_back_to_bootrom(brom_cmd);
 }
 
+static bool is_brom_usb_boot(void)
+{
+#ifdef CFG_IRAM_BASE
+	u32 bootsource_id = readl(BROM_BOOTSOURCE_ID_ADDR);
+
+	return bootsource_id == BROM_BOOTSOURCE_USB || bootsource_id == 0x81;
+#else
+	return false;
+#endif
+}
+
 /*
  * we back to bootrom download mode if get a
  * BOOT_BROM_DOWNLOAD flag in boot mode register
@@ -51,7 +63,7 @@ static bool check_back_to_brom_dnl_flag(void)
 		boot_mode = readl(CONFIG_ROCKCHIP_BOOT_MODE_REG);
 		if (boot_mode == BOOT_BROM_DOWNLOAD) {
 			writel(0, CONFIG_ROCKCHIP_BOOT_MODE_REG);
-			return true;
+			return !is_brom_usb_boot();
 		}
 	}
 
-- 
2.56.1

