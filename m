Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97C45606A326
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 11:14:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=TtzXLZBh;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C3D9s8hk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cn2bj6PF
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 648D182106;
	Wed, 16 Dec 2026 11:14:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Cu7U0DKHQSVD; Wed, 16 Dec 2026 11:14:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B81EF8210D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797419661;
	b=aOZLeDEorHvCF7yGX7UY50fSjVcUhQKRXT9UcVEZZJoHv3b2P2dS+y76RMB+uwFq9XYB
	 THERQZXcjYlickoNmF0AMsMobHx+qYRCUNSD2fkvkdH7szsxr9NTjh3duoAx9oGymi+kY
	 7HgOl5ZkZ0OZtosBMvJ9XM48bbf3IFtsuQNLlZFbY1xYyZR9IUh8aoKGQyTPYhDRVrg5S
	 /KMpCtb5oPODjoMMDZ/iKy63k613lVAHYfSfEkUxmOHIhhS048mDAg6k0AxoVoPCSUydO
	 QUs1MjzRsGk0Gj2XLzNEax46Gs1NbDmH2/ifLfcPXcJ0qi7Cu3m9pvbstlkaxOdeAJw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797419661;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Content-Language:From:To:Subject:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=ndZ6+s6wgzXLicL6ol/vyX1xtRqweztezmNEjiuFZy4=;
	b=chTBJD8w2fyyfO8ZOhGLyOHI2Owy60qpllqN0NBIER0FD0IhLACtO4UtrhERk7zwlm9z
	 IXrvgHCOKRJLoJmlCMD8Mt4M3DRleS56kK6rXRccxuedF4viw8KaGSg1gSrjbsQ+qnPCH
	 y5WOjG59AAt66vMmhJN4r1LeNhhVwHAixtPzqPx8z/9tlfPCKUFOyiJvOapDQBysFBDYS
	 02SPUqGUoinsIDHGE2bnh+TIIhcXUKOsi/8l12LkRb/wt39ckYTNX1E044HuhBwmip2VA
	 y/eKAnnArz6sw1FGjZ/A7HaEdDlchXMB+ZueAdEsfqxiRajDSlSgfxOs2y8bQUKqi8A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797419661;
	bh=ndZ6+s6wgzXLicL6ol/vyX1xtRqweztezmNEjiuFZy4=;
	h=Date:From:To:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=TtzXLZBhGMCteJy9NBAQB39tTc5uqCx+ftuRlYyPXfkCL2uDhYYbRHaSfQVsxgHh9
	 lqn6JTpQY7z/RcvNS/yola9wzDbUaN9Fm32iqEiS8Kiu8W4Fnqw3nx6FFysqcb7VJc
	 edx+5VD0TzeQWlTfC6KzSO/iy3jmsXB7koXubZoMKtYepzOL5+6j858xLNGbpenCbx
	 NLLOhBMSp4FkhahRhjhdECyJ7s1VUjxMVVMHVnGezQkizZitvAQJei/a9n4srAGxNZ
	 g9zPBK7s6enFPIlRTRLD7rAOan+BiQzOUItFYL8MNIpzqwdJ/G0yNp4snd/BNMRJRD
	 W/PZf15MkmMEA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B81EF8210D;
	Wed, 16 Dec 2026 11:14:21 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 2C00C2FB
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 11:14:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 294A640E59
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 11:14:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FWwyYdaok-_1 for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 11:14:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org EDB6440B77
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=205.220.180.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.180.131;
 helo=mx0b-0031df01.pphosted.com; envelope-from=gopinath.sekar@oss.qualcomm.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com
 header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1
 header.b=C3D9s8hk; dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=cn2bj6PF
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by smtp4.osuosl.org (Postfix) with ESMTPS id EDB6440B77
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 11:14:18 +0000 (UTC)
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BG9qB7b009102
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 11:14:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=ndZ6+s6wgzXLicL6ol/vyX
 1xtRqweztezmNEjiuFZy4=; b=C3D9s8hktSJFB8FGy4QkqxvM/KU8OE+tK0skF8
 0VkEPxd2seZURN/YthMPilhRBOpeuaYfdxy806Jg87DoksJHxddjvLqDrJD0paTO
 0ce0QNsXYN/ajAD0QOAs1FMC5UAcCVf4kCU9hXXtJUtdloP5UTCbKIEDPuI3skmy
 Ep6J8cSGwixEK9VB72Cm6bVyeZr8NiOdPaWJp1DYEOMv/6EAYabNxXuefHREQ7HO
 EzG/RuUWqHygI5aCubkq1ne/4UX2eRJFoijxlWM2Bi2l1CKe9iMWdMbTdzSih1bD
 LFP32K6s53ScFMamNSr9suVHX5bWjnITU6MEB7/KDUmB+hrA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com
 [209.85.216.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkrd0ge90-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 11:14:17 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id
 98e67ed59e1d1-3b406934d8fso394841a91.0
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 03:14:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797419656; x=1798024456;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:subject:to:from
 :content-language:user-agent:mime-version:date:message-id:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=ndZ6+s6wgzXLicL6ol/vyX1xtRqweztezmNEjiuFZy4=;
 b=cn2bj6PFNtNaIk+Hc1ukuRjC59MqVVVLmPhQn8PCuNcTnr3wL3M1Wb2GhPc1VzYvKQ
 gRkmy1lqsGMEc1pCcnwg5zYK+UtVSirCJJYOYVrVCEaDlohvo9W2ipDYr2bcDxkOt0tN
 M1tmdMoVnA3iow20IEBVdnRcayFkMwbODXxqEqSbn1n2ci9fVsv9EWmoBXWXLPO8vWGt
 X1/U0CSdv/hoP+bbabkbwDYuN6ohCNLVuB3qH3wlTshHwVdGAMgf1s7Ov9MOQpSeAZD2
 md0PoQ478zsW0YuY1GbEqRKBbXOKB5QSCBgTTwIq+TzwrAo3Gg4nTMmhQ/uw3ravCW9p
 mCeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797419656; x=1798024456;
 h=content-transfer-encoding:content-type:subject:to:from
 :content-language:user-agent:mime-version:date:message-id:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ndZ6+s6wgzXLicL6ol/vyX1xtRqweztezmNEjiuFZy4=;
 b=Dbp0ICnJC3OEeLnAK8JN6z+tCRnMVNBkkHdbVCwXTyU2OnHYmMsZpaeL85IgUB8uxH
 uKSpa6VKtWM9991MBg0a1dogskQ6pBgxKSRH9vzItUvDuI2SulIX0FI98kpC7DGIgytn
 hpjI/Uvafwt5skFcSBlv2GCg6CrieEt/bWlSI1+F/5O5+NnvbCo4Pct/a5ERQGZS+dIS
 SJTFsU3wEw10yxlhTXT5fKX48CN8+shQ5blNU0ohdlhrrt9xSe2NJfGBaeneAcqV+xPz
 tlkDfxak77UWVby6zdk68dz0dhKARsFaX/SJw25XPkcNOjphSKp5i26XbkMWS7x/BNbG
 B0Ag==
X-Gm-Message-State: AB4q+uHIzkJ4hywKwrTOX9Pum241tw/mR4u9ooyq/upeuE3TeyLb9G+F
 6B8BC40ScUn0E0fDdC02anvdYTGJHMDcQowgGHVRUwPhAPOjvB2SA9F7HQGfpfNgZwE4ZXx54cX
 iz9bBFPmniQWryg4AuBBNMO74dWGAJSUcpMMq27X4OR5HlSYbYmBv0Wl4lG2/KdV5qe7kpsVywQ
 XzJJg=
X-Gm-Gg: AZFdTZf/D1vF7U6tpTCCivARASj4dcJWiZcQkGFe9dRQCK4kibhznkGmSPr2NVCfX1Z
 GJ3ee9t4SrxNHVnYTr5V+2pQ2wY+54uqErDO75xYxbzKylqBOUboKSvzzG7dA5XNZPbWInA4AZj
 tJiZ0WoKukE7NIPY5iaEbzziaZX4kTJ9uNrUXGMIGZXwa60PXLpyLmWzz+NqnAHx7u/d/F7LDCT
 qfvZDeA5wvfLLmQTkxuBfkoRJQFqMRA+PdaJOTN83lW3g/TA6dIO+LlPFT/bqDGOTbG8JDY7yOb
 IVUX+7ajUPWEwvd1f+TJ+c0C9DlqGQRm5ZjnJH45sYo5s/DbL6Re86rrf7Voipe0oHSVWm2HzMP
 zad+8y2tsMao/Kaw+GmBRodVrbgu1b0jqnkR+WD5zGETA3vwU4/bz41xoxpKJNgfWV4NDLkEhQU
 2qkWCwaQamPKxrsYsG
X-Received: by 2002:a17:90b:1dd1:b0:3ac:73c7:9c07 with SMTP id
 98e67ed59e1d1-3b945e33bc3mr3902555a91.0.1797419655847; 
 Wed, 16 Dec 2026 03:14:15 -0800 (PST)
X-Received: by 2002:a17:90b:1dd1:b0:3ac:73c7:9c07 with SMTP id
 98e67ed59e1d1-3b945e33bc3mr3902506a91.0.1797419655145; 
 Wed, 16 Dec 2026 03:14:15 -0800 (PST)
Received: from [192.168.1.3] ([106.219.179.114])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef799f8eb8sm4736405b3a.24.2026.12.16.03.14.13
 for <u-boot@lists.u-boot-project.org>
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 16 Dec 2026 03:14:14 -0800 (PST)
Message-ID: <f014e9d7-c6ad-4402-bcdd-9ab165835bdb@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 16:44:11 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
From: Gopinath Sekar <gopinath.sekar@oss.qualcomm.com>
To: u-boot@lists.u-boot-project.org
Subject: [RFC] Decouple multi-bank support from EFI capsule updates to support
 A/B selection
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: SMRdYWGqbzLsbuyZ0SKeUYBLkV25uh5G
X-Proofpoint-GUID: SMRdYWGqbzLsbuyZ0SKeUYBLkV25uh5G
X-Authority-Analysis: v=2.4 cv=DaWCOftW c=1 sm=1 tr=0 ts=6b227289 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=RkUJZNqTjwgNHy+kE1Hk2A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=Cq2dgvIOgPoDaarN-WAA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NCBTYWx0ZWRfX/60F8K4XG4pV
 iB7A0IxeF/Vazp9e5OqKtiF5pVbVO/585yva2Eys0j+7nIlnuE8EI8HoSjaSGvCvMf4VPpanWYD
 LN1wUK5GYiOmdYfTozgBEfrcA1HLcYE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NCBTYWx0ZWRfX3d1RrBe1JMFE
 iwQxM2/qLm0mL8LP06B17HOkAo63+MJyKY2yJXvnh7wawh/khiqwetdkdB7ZhopzhyYEFrDdJdI
 /bn4evyLcsqb1Rrjj1D/lbwDFHHT7LokdCKHi1OYGO4mcukf8FP+PmW1wKlj2sygYJHvm20Ng4l
 AlbuvUYkSwiY1QnUroi24C4yDCiLopr6ownwB2mFzrDzJYDrsANvLb1DY0LSvAPq+/j4DKqOWeK
 GVGNDoti9qladSBh6lbZSPdxVtD8mUc0TwlaEGeZTiDFhljHMGnVx8u7ikkecU6X9/BDtQInWNa
 XEWJkApvXJLPi6pfRCdn0xnDXX1UP7rze4PhiyrKG0yIB/rA1PkRECuSL5EuF5gmlDxrP57kV46
 lXQw9Ztf5d+C6s6SprnU+lDRD0XlH19ImDRVVaAp1pAs1l8DwmMbo69k14UmKahdLulsPGpRjZz
 EopqB45TufVzB3IDiEg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160044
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

The FWU implementation in U-Boot assumes that the multi-bank feature is 
used as part of a capsule update. CONFIG_FWU_MULTI_BANK_UPDATE depends 
on CONFIG_EFI_CAPSULE_ON_DISK. Also, fwu_v2.c mandatorily expects image 
descriptors in the metadata and the library itself manages the bank 
state transitions and the trial counter.

In some Qualcomm platforms we only want U-Boot to read the FWU metadata 
and boot the selected bank. Updates, bank state changes and 
trial/rollback are handled by the OS. So, we need to decouple 
CONFIG_FWU_MULTI_BANK_UPDATE from CONFIG_EFI_CAPSULE_ON_DISK and image 
descriptions need not be present in the metadata for A/B selection.

I would like feedback on the following direction before sending code:

1. Decouple CONFIG_FWU_MULTI_BANK_UPDATE/CONFIG_FWU_MDATA_V2 from 
CONFIG_EFI_CAPSULE_ON_DISK, allowing FWU multi-bank support to be used 
standalone.

2. Accept FWU metadata v2 with descriptor_offset == 0, i.e. without 
image descriptors, as allowed by the Arm FWU specification. In that case 
only the bank selection fields are used.

3. U-Boot handles active-bank and state transitions to INVALID when the 
current boot bank and active bank differ., Make active-bank/state 
transition handling platform-overridable, while retaining the existing 
behavior as the default.

4. Make trial-state/counter and rollback handling platform-overridable, 
while retaining the existing behavior as the default.

With 3 and 4 overridden, a platform that lets the OS own the state and 
trial logic is responsible for rolling back a bank that fails to 
boot. U-Boot will not do it.


Thanks,

Gopinath

