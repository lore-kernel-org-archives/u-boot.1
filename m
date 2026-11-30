Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5B2A606A31C
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 16:49:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=DjkM9WNn;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jDQ7O/j1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fjwv5F3v
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id DBA0240640;
	Mon, 30 Nov 2026 16:49:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id B-xB4UU0Z1Vk; Mon, 30 Nov 2026 16:49:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 116A240655
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796057346;
	b=dPdHQENscS9+xxUmJPTW53uqFjjfQp7/o5Swz8QWIKTzP5PA4a0zhznwc53SLgghHxuz
	 OXgEaITtUfxuzHgJeKngmciRfx02mYaVsal6ByCpQ3XhL61plmv0FpIzf+TDSNwzKptWH
	 idxfvIWN0P88BYqJgxqdPtX8X+1tJKL0UmPCWcsBAIblGk/MWaGsOUURHI+qsxt7+aiqO
	 e4SkCLFlPSoM8buUeBajeZTcgAEfWi1pXUjemnXkl2xnl/5ViI8a2ht7BiNqwyEieJdwe
	 VgfWC3qP2tNbf5EyTHRDIa9JSY7P215j59wJifG634Q2hKBtLfWec1VF9nHN7PooVGw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796057346;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=YX8sEURE1hu0AhQj4eX+kSg7+hw+xufEjPiUWfkR/MQ=;
	b=qP896NZtcizyqoBaFngQJE9/+PoT4Ob+g45LelHJoYb/UsJAjMIhfMtZzoVWpXIf3mI+
	 EJ6R4p28GfSdGUs5xsSlUrAJElkft/PW2OfwtoW+y9NiSfM/OQZt0NAOKjYH7zOifB5gs
	 NAoe09/hRzashpoVbK88ngymx/8nBMPVi0WYm9BLeBQxbQdsk30KnT72/jYCf9RBg778Y
	 L5EYneYHBrwQBPPSFKww7e+DxPPgIywHFXnMesqs0kPBPvfvvb2b9sY2mx+6p1w6Efzr2
	 MG71yD+f1dQ8oqcN+GQJBQFfGiiYG/+WibL/MZkv4AhTIm6aOnWe6rrsPHT9uk/9f0A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796057346;
	bh=YX8sEURE1hu0AhQj4eX+kSg7+hw+xufEjPiUWfkR/MQ=;
	h=Date:Subject:To:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=DjkM9WNn01ZnZ0w32LDDppk/p82DuJewaUTHwwKIgiAsQCDZaPjQ9xoZ+KAWN1O7R
	 qSbL3XBBVUOrqhsuvsOAYoYlpUQKUGpeZWWuC7bm7TTjGEoYyqUFYLheSQtAcVCyxb
	 yED6FcOtx41LtuqQ2A4PN0KU6etnnzHrtiHoeJ2WW64n+YRNNqhZekbGOYxi+vhOI6
	 dFZm+Ll+OBPnPnLi5gxxvsRNkh18a5WAj2x9tmCtUHZSyRM6R+PwnCf+fQj9Gflm2T
	 UUZt9tbvOBARNMtan611ZFDTBQ7rE4f6nHRGlAUKQmk5pwfysijK4Wp+u90dSulm09
	 CtUbZ3ACmHrhA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 116A240655;
	Mon, 30 Nov 2026 16:49:06 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 1E65B3C0
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 16:49:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 1BE7380DC5
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 16:49:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uTMpbMSOP5wh for <u-boot@lists.u-boot-project.org>;
 Mon, 30 Nov 2026 16:49:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1B43D80DAC
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=205.220.180.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.180.131;
 helo=mx0b-0031df01.pphosted.com; envelope-from=aswin.murugan@oss.qualcomm.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com
 header.a=rsa-sha256 header.s=qcppdkim1 header.b=jDQ7O/j1; 
 dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=fjwv5F3v
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 1B43D80DAC
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 16:49:02 +0000 (UTC)
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AUFjwfC2696931
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 16:49:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 YX8sEURE1hu0AhQj4eX+kSg7+hw+xufEjPiUWfkR/MQ=; b=jDQ7O/j1onij4kC8
 biyxuK4cjRI/yHwOIQqff6cc6hc421+0DIJArbAMgsM77XNeH7+pgYIm2SiaPnGN
 0HevQ2C0nPVSsysr4U67furdR/UNZgoilC/eySmPx35ceAfDWs26BOpTdyOs7Epj
 w65FAhj13c/wi5FcZ67tr8PxMcz8eJ4dwAS4nz4SQUgu4Mb/1/ehH02NXSzQaSGl
 7/rukV66AX8sIcfNGfDUC+UyHzo2OjoF5JoGJmdTkPeiq0vECN0wE9PTd7RtgfvD
 5exsUPUevwEq2TQYxJUfuwggnre6hxYgCzua59Oi3VsEaOCZ84WMx55UJ2vnFVui
 qkT1Tw==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com
 [209.85.214.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9793hk8y-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 16:49:01 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id
 d9443c01a7336-2f0ac2d8225so64074685ad.3
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 08:49:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796057340; x=1796662140;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=YX8sEURE1hu0AhQj4eX+kSg7+hw+xufEjPiUWfkR/MQ=;
 b=fjwv5F3vjCBM2iSVQ4mzacEZofums8Ptm0yduBy9n09Ynjb2K7JnsUAVMUxpCmU9Nj
 vcwzk1ntzpxqQxtXu/Din6y9xNyrdeXALXQ5R+07nGHBIJfph4VlDa99S+M8HTg2WpnA
 t4lGHqqSiH9Jl7twIB5Ltg6GQDPTP5toUqBehNQgmOXM6LNzP3PrcmFquPA5Sr6MEolE
 R44ZDXizbP/Rgr/0eVNPfjMBXLK7PL6gsceEyn+163SOkP+oMCgDPWNy+nK1fCL5SBjk
 qrnjk3Mw5S/BYcDzWw4oO2XgCC7XuqbTh0UnsEbYEyLG/9kBwCJBO83HocsM5o36DQuF
 JxHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796057340; x=1796662140;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=YX8sEURE1hu0AhQj4eX+kSg7+hw+xufEjPiUWfkR/MQ=;
 b=STz/hfWz5oi2iXmC7LqoiWMqh4Y/NC475MomY814KVbnBHsY98QBxBEiZSNGgItLMY
 mSXUNFfdtQnafpDopHfh6yNEBae99uYzACrEDEB5JnpZ86FrUoDR2mTQbcZ9MeCNKZs4
 IAu2ciQO70W1UfOGcROxFyDKPv3Atr0uHpNg29/RaCxp7oKHa+kZ2VTxjd0MnEQoMW18
 PF0mDkrUNXte4KxkxJDuIQarmTOyDiCXnOv69b+45zNtX8dN8d0HkDOhbvA76kZegI2B
 bPRmreJUvnNjSrE0YUXqbO8abOlhF7QPHboGXNZzhV/6FBWOJHxzbV4pz9qz5IL/j2/1
 YpSA==
X-Forwarded-Encrypted: i=1;
 AL+hErHY0bqT5jWLQOC94wNKzxByfTxrpvaMvIfS1hzGJbR+0lwsNbaD8+ywg39Gv4uFMSwkDaAwETg=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z+DuxpxPkC4yGAUJNCVibW8ppLWwo8KAC7sWQZrQdJOmRNjlnrY
 xqFQnkYZJEu1Lfw6BXiVHJ2PRiWE4CAGqfdjGFq9UvLEIzXeU8eeWPvoW2pOWNA1vwkuQxr6k1Y
 PikssdOM93MQEgq6KIEvmVY9EYlq8O7J0fvcENIXbSgcnIySwFN9vherigp9U7nj1/ySAvYI=
X-Gm-Gg: AZFdTZfUEiar8o+8zf2D/QredfgeIF93OWAfTJ2dWb2RCycX4j2+Sb+kANImArgf2Nl
 63MgpQtIHQBxpBB8NH31xsB9sAanBwn6/YUG96sA4OI6WWz9Yrqo9Vq3zO73DlNwSFgpdLXFY9w
 odSUWR60gq4u4GkU7eO6pOA10O6Bl02FTmCPpKyRjrMk3e03AgwssPTXUEtRvecpgdjczQIdqki
 xWlHftg4arNkCsx0Z9zgIiaAZ2dFFtd7dMTuzyYrM2TwPKRDlmI+1kb2bZNBKJRrKQss9awNAdT
 d3Frfp5eYV2ILpAlNAnHqjW34DQolzX3Z/41AWUxkBXt33SA2I3AM3g0AQ760vR0xVgHnERtfVW
 e1CuF6Meh8c7DZL4yphTueu3oXAacyyhVR4DMjkqwMs0wmRDDlPpafbC979/kfI8B7lGWcm9PRt
 uF1hdZ/CGxxVR+DNwwEjUs5d2fxFR7xfHKOJuRmTw3YA==
X-Received: by 2002:a17:903:32ce:b0:2e9:5971:122 with SMTP id
 d9443c01a7336-2f03f1767ddmr371499665ad.12.1796057340247; 
 Mon, 30 Nov 2026 08:49:00 -0800 (PST)
X-Received: by 2002:a17:903:32ce:b0:2e9:5971:122 with SMTP id
 d9443c01a7336-2f03f1767ddmr371499365ad.12.1796057339652; 
 Mon, 30 Nov 2026 08:48:59 -0800 (PST)
Received: from ?IPV6:2401:4900:1f2c:7b28:e12d:c74d:a1e2:b972?
 ([2401:4900:1f2c:7b28:e12d:c74d:a1e2:b972])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f04ed9620esm164141865ad.26.2026.11.30.08.48.56
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 30 Nov 2026 08:48:59 -0800 (PST)
Message-ID: <365ca65d-44ba-4acf-a92b-69f7d5457dc2@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 22:18:54 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1] usb: host: load Renesas xHCI firmware from a
 build-time supplied file
To: Marek Vasut <marek.vasut@mailbox.org>, trini@konsulko.com,
 bmeng.cn@gmail.com, iwamatsu@nigauri.org, neil.armstrong@linaro.org,
 jbx6244@gmail.com, senthilkumar.l@oss.qualcomm.com,
 u-boot@lists.u-boot-project.org
References: <20261126062031.3858066-1-aswin.murugan@oss.qualcomm.com>
 <4afe2880-1663-49e1-ba2e-446e7cfdb8ce@mailbox.org>
Content-Language: en-US
From: Aswin Murugan <aswin.murugan@oss.qualcomm.com>
In-Reply-To: <4afe2880-1663-49e1-ba2e-446e7cfdb8ce@mailbox.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2NiBTYWx0ZWRfX04uoeOHt5U0M
 oOoxfkVIyaDnAycHEHH04AvC//DZ/i1xd4KeHJHYaOWAne1pvA7G1KHo6cwlmOy4GRJbNTnofec
 ESDFU3KVjsw3Q4YZRSarl89G42k72nA=
X-Proofpoint-ORIG-GUID: PEjfsH4WvKxFUHiT1GFtaLbTpJ1srFOL
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2NiBTYWx0ZWRfX7kmq2B18lA4t
 JTnQgvQqTzbUDWsus05MpKmgpE8jtXbZrvH9S3vnAsMqkuhrDYsVlewAdBuN4GXZENlBTLDJTqx
 Zh299DC2ysFVMKfCHBDwuOUR9nrtZYgSBnW1C6BXuxWxXp3a3xPz98E4TUr9aXT3NrWuAi2WHxL
 3z9iHwBd7/FxPMNMvytt1kx0jOSZp3ttdUjYV8wPHsUcSGh3QeDRTk1tEKG4TuChOJvblsuC7tJ
 kA05G9vfYCFdFxP1z1P9ecdFy+X0ArsBe1tn9/sl8iaa1OmrmQQnCgapVBU0acYFp4WiMeZ2J9x
 AEskSCuAcxAMGOETtaLMyaj5H2B5oICNBOPfMbiauKhX3jWAdsTp2QejGxNCUZ796jF/42pduBv
 3z76sbm/1Y29RDxsQUPEbISiIkrapk6x2SpiJsCE1bwordo8TVxACq0BmEbbex3Sdod6g0+dDv0
 dx8B260wSSVEdrZnvAQ==
X-Proofpoint-GUID: PEjfsH4WvKxFUHiT1GFtaLbTpJ1srFOL
X-Authority-Analysis: v=2.4 cv=GP2dgeNK c=1 sm=1 tr=0 ts=6b0da8fd cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=l5aqjeAUJTFBZ_ttaiwA:9 a=QEXdDO2ut3YA:10 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 bulkscore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300066
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Marek,

On 11/29/2026 5:44 AM, Marek Vasut wrote:
> On 11/26/26 7:20 AM, Aswin Murugan wrote:
>> From: Senthilkumar <senthilkumar.l@oss.qualcomm.com>
>>
>> The Renesas uPD720201/uPD720202 PCIe-to-USB3 host controller requires
>> firmware to be downloaded over PCI configuration space before it can
>> operate as an xHCI host controller.
>>
>> Add support for supplying the firmware at build time through the
>> USB_XHCI_PCI_RENESAS_FW_FILE Kconfig option. The firmware image is
>> linked into the U-Boot binary using .incbin and exposed through linker
>> symbols for consumption by the xHCI driver.
>>
>> This ensures the firmware is available before PCI/USB initialization,
>> without requiring runtime access to network or storage. On platforms
>> such as QCM6490, where the onboard Ethernet interface is connected
>> through this controller, the firmware must be available before network
>> initialization, enabling network boot use cases.
>
> Can you try to use request_firmware_into_buf_via_script() and load the 
> firmware from storage instead ? This way the firmware can be kept 
> outside of the U-Boot binary, which is preferable.
>
Thanks for the suggestion. Normally we'd agree, but it doesn't work for 
this boot flow.
The Renesas xHCI controller sits in front of the only network device 
(USB Ethernet), so the controller must be initialized and its firmware 
loaded before DHCP/TFTP can be used. In network-boot deployments, 
storage containing the firmware may also not be available at this stage.
This results in a circular dependency, when the driver's probe() runs, 
neither a usable network path nor guaranteed storage access exists. The 
firmware therefore has to be available in the U-Boot image itself, which 
is why it is embedded at build time.


> Is the firmware loading code imported from Linux or written from scratch?
>
Yes, it was ported from Linux xhci-pci-renesas.c, will add this info in 
the commit msg for V2

Thanks,
Aswin

>> Signed-off-by: Senthilkumar <senthilkumar.l@oss.qualcomm.com>
>
> Please use full name for DCO.
>
> [...]
