Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D24E606A324
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 12:38:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=cD7Tkd/u;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Fhp9935b;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=koLiii5Z
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 30D2D82220;
	Wed, 16 Dec 2026 12:38:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5gtu5U_9kpFw; Wed, 16 Dec 2026 12:38:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org AA3BC82224
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797424720;
	b=tAwLBmvQkj91GG8B63OCEjBEdBbggz0bSgeYCvwPzVM5BMz0QNwDbi4CEwTa3iyjFQWU
	 gD72tf1rEQJ95hl6Db17cE8PzubYVmhVrHQ85ji/dr7XjJs9eS45zvqaXIxjF9tecn3mE
	 1ttY/h9eruw2amrzoDTmEfJUEmFkwXhY7/xUHafnNgwmK921T/6FXz+yPpUV2OvO9OG2+
	 u1ArdxtzDvi4usQs14Uf0ifgtuBEO2C4Cv4SRaFu0InLIts79Ip3olSZXUK1wmX9cUdUD
	 kOUsBBxB+6AgFwHRSxx+AlDGJCyyqw9rICh+p2XlfG4C7cFpbwVWTISoxmd0skTQcag==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797424720;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=XNHtPGcXaVoxu78H+te6C+yvlaupIaV+0FjiN87ifzs=;
	b=TkR4WoefpzxRWOMxbT97MQo2iM7Wi/GdfGm2d+1VeIjP0Ha4D/38H1hGcpK2MDz0xX9+
	 ElOZYuNLJ16w5imLobAhLhooGTy5AYFxLLUNKTJkNyJpQc7r/T/L3lPW1dnoBSZ9wacn8
	 cEbYMLZnngfXiXQNffmPftYNDOhBsSyX32OjOFLgLztp7ThW/rIGSov+11X66oNfBEVwH
	 1hyNKK5jxLvNDRUjll3PqwHWccCl64Q4uJ1mPB+Jc/h4vnUxC7vvKaRGnFu8GJ8qqpNc4
	 T96tueEr1GU6QJcTUFxuqcokMgJbzIha+xGsB7uwgflZ3jUy8ykKcnuJ0rN+DlDHiuA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797424720;
	bh=XNHtPGcXaVoxu78H+te6C+yvlaupIaV+0FjiN87ifzs=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=cD7Tkd/uNb2dKOPvPTyWBGKdNgrT865WibfiPeD+QfEfiyl7JoGpNa9mEJVF6F5tK
	 2kp9XS9R6MCfSm0K0nVIOg1U1kQG2nVj3gJPZYkAahbZPRrRz6p78py9/NR1Lln9Mh
	 d/DV+p/IK5H8aTwjhTyyISogI0T9kHLN1xJ9qIpTzENflbURgvchPIYH+1yCqKMqIp
	 KFxNixZVY0LgMMt6jy4hg/S0v6mjMoOQjuGX6waUVuyQdQj2KsvkllUW6tnqJfFKIJ
	 SrhbqzWu88KJuLyPbxxz2Qy4i8zgq+dXCzw99CVvNlhCUtAyqi+rfRkOOJango9aeZ
	 tm8bejsr1yfFQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id AA3BC82224;
	Wed, 16 Dec 2026 12:38:40 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 5C2441A6
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:38:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 4151140A86
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:38:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bDlLGopOrMRb for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 12:38:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4E38E40A43
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=205.220.180.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.180.131;
 helo=mx0b-0031df01.pphosted.com;
 envelope-from=balaji.selvanathan@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com
 header.a=rsa-sha256 header.s=qcppdkim1 header.b=Fhp9935b; 
 dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=koLiii5Z
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 4E38E40A43
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:38:36 +0000 (UTC)
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGBb1P91449314
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:38:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 XNHtPGcXaVoxu78H+te6C+yvlaupIaV+0FjiN87ifzs=; b=Fhp9935bCgndOrF6
 qc+7GAwdjpxML38OzLKelXKIYkABYAB2Ni+7JibsJ5VstnbOXlCACSfqhW+1sApB
 LRaKfKK9YmabdkQgeBF4/frkL/2oBih/s8QV7ATCvBmB/M+Q42wMwhi21QvSo2Kq
 PEdKOFtV6Nnn/OcsZfcRFO+zgUX5UExoZ1HHH3FptdNXzWND1LE/11R3qYQk4JpM
 EzMm6D2M8vtryRaG0aVrEcifVwjByUwLuLeVH8vuWEq22OGD/A5Hlzg4L/JHO+hj
 CfbN7CRodizl7czjWvQRDy2jAX0ZywXbXBvQrSAjTGq0kSJyC9h7IqPGHDaidv98
 Q+2dgg==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com
 [209.85.215.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkse70cjp-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:38:35 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id
 41be03b00d2f7-cdaf2073b0cso1183413a12.0
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 04:38:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797424715; x=1798029515;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=XNHtPGcXaVoxu78H+te6C+yvlaupIaV+0FjiN87ifzs=;
 b=koLiii5Z1EImRTChM6tuWApPk5hZNhk+fzTKyyXqks1js37xbm541Gb3QgfZvS/e/q
 gAfF0ISNdixOLlriTaXo4jfFUaDBF+L9+/1Frghhmx3/3eNRv0PzD2od8ZqMGB3KtN3J
 RFCrk+r4yQ1JmFFJsKlxsFTYHXndC278T1/ABQLCsrgPOz+WbyQWtMIfH+2AJVCB8lVm
 VTL9u+soR+Bkg8Lkazr9e50b4u7I7BHxvJcLWcKO2+LsE+H5NMwY9tkiKO3ayWWh1jEc
 crLeYwqsBLUB1TpxK15KX8ioCfnXrqNK0G3M04eAAK3+vfaBno5jFC/rhutXzmmB9+By
 jqCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797424715; x=1798029515;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=XNHtPGcXaVoxu78H+te6C+yvlaupIaV+0FjiN87ifzs=;
 b=1eOArPghP2bYfV2IOGfoCLs6DDjmz/hP0O9Pw+Rdl5zCw7Lg5U9GiKjoM++Lxfaynh
 ucw09wW1QsB549UdbWZuEyxxjooBriS5nftaEnE/NxvS1CWCExXonwJrisiWB6jVRYmD
 jvkwr0/Btli+RL3ybTdMBt+1Zp3GY9e3AHOOCmLBLAzhO1FBYAIx46ck+l2F82vKHdXn
 /Tg2qjUTCrzWR2TDsOG1+DYSExZGC1t5OW66MEbBAZkdHQLk7/9sUQgHEVsFC9nSSnVx
 RX9NuWLM+qGjKlWpmFQvMe0a22tWmLrXvgNvKo/lwIrDLdJXD8vCw0NpyYve+PfWDauX
 cdGw==
X-Forwarded-Encrypted: i=1;
 AL+hErERWNQfG1Z3OYaeq/ud76qV41ebqLwPB+rReSc1ncStQguXtrlFW2DXR5uMYldKlTjXWDMGGx4=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uGc9ieZeJotrk93vfGeJXgUiecF9Xe+zRWyqboU6WdQSKnwXnXV
 3oXB5G/QZ4PDnkaPn0owdtbDD/CE0ZCyLXyo+CIt2bC6mSiMcPB/KwLXx+XMgZp2oTU1RSxJpj5
 aFV+GddAJ6qWNIMEBxzfdXIu4zbnL07Omv0RzntuxtL+iAglkN82CWIE7roc7WZrJ/hzpm9Q=
X-Gm-Gg: AZFdTZfcWbJD//9idumZP51KiD1rOlYzsmzE8HCll/Ac5lMkSu2FRwtBIz/kHFDPLsg
 dZ8rGb6ccK+gmt+PFzEiik5L/LA8QAfLGvPyLktFkjTTv8R5uagiXZP8OSexkxxqW3g8se1fnCE
 MyZO6X8Bwc1naeiHz/3Fzp/gui68KpSjisimIwEWcQjFg+YTH5RDhpq5rwKTwFAVxF+JwCUARrU
 ddfkCL+E30xXx15dZpcTOs88CDgB/LQwhVjBiFnxSnpXcprXB+edr3EUKz2T6blpYa8unqvhbcv
 mxnXZTp3PqMTHPkInUV7qrSNgpcUG6I+3IzOaPl5TZnbHRKl7XhJUFinMo3c4kyiuya2uLM3poi
 lfodLUdFK7CJke9QN0swvdX7K50bWL2Nr7J/YtrZZ9B2iAC0zq6tErxD5EAPsFmeF/AFmW+DbrB
 ZcKzoNouQU60hSbOZb8co=
X-Received: by 2002:a05:6a20:e292:b0:424:9fc7:c5aa with SMTP id
 adf61e73a8af0-428608b766cmr2228098637.46.1797424714809; 
 Wed, 16 Dec 2026 04:38:34 -0800 (PST)
X-Received: by 2002:a05:6a20:e292:b0:424:9fc7:c5aa with SMTP id
 adf61e73a8af0-428608b766cmr2228067637.46.1797424714351; 
 Wed, 16 Dec 2026 04:38:34 -0800 (PST)
Received: from [10.151.41.0] ([202.46.23.19]) by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce3daf8b2f9sm2708494a12.23.2026.12.16.04.38.31
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 16 Dec 2026 04:38:34 -0800 (PST)
Message-ID: <7973aa4c-f982-46a8-9778-dc392a1c9acf@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 18:08:29 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] clk: qcom: sa8775p: add USB2 clocks and GDSC
To: Sumit Garg <sumit.garg@kernel.org>
Cc: u-boot-qcom@groups.io, u-boot@lists.u-boot-project.org,
 Lukasz Majewski <lukma@nabladev.com>,
 Casey Connolly <casey.connolly@linaro.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Tom Rini <trini@konsulko.com>, Royyan Zahir <royzah@gmail.com>,
 Alexey Minnekhanov <alexeymin@minlexx.ru>
References: <20261116-sa8775p-usb2-clocks-v1-1-36e28f6d47d8@oss.qualcomm.com>
 <179742223449.2855751.1225507418571573415.b4-reply@b4>
Content-Language: en-US
From: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
In-Reply-To: <179742223449.2855751.1225507418571573415.b4-reply@b4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1MCBTYWx0ZWRfX1tNpS8ASGjO3
 zGxVBvsg+Smf3itoVwN5Ts16K1xfPqKVoPoqDcEDHYWTVTAUQhnaKLoNw5VrgerS9XMuvmdUGr5
 JQuYiOLj6d2p6LnVtMv0JOMMiTF7Vfs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1MCBTYWx0ZWRfX0ouKvv3dQejD
 mFek4N7FGC6itWabMZjJS5A7UJVbk/Il4cLuj0SXDDvRIEHTpCrAKA2mpXoAs9/Qo3K8S0DapzY
 E/mO5IFUTnQusgy21N5LfgDw+ucGLM9ytePWu2BOPBb7FwwwhRB2yOzfk7zu7VeWLTbmgmhCIxV
 eWyB4M7YmAUGek48EmZRrK+4CVeuhPg260Wa7JFBKIJ3cTm5fw9WLY1bK/kiL8YEx7skXwtCQEz
 aPsjKWvoy2X/716CO7yGkY+bpId7JNb8ow3GVBRPfck2cnhHJoYBCzzyspP9BjCqI8Ig3ZHVA5v
 SX19n0XweAfoiiHMEvzzKdtS4XoKUauOIhfkcD7RHu6dUQcy1sJYOxVQJcEynxhdeuXXUrgt0LG
 /O0zrYSIHPPRBDPMl7KtVI/O16zN+HWjZK2tFad7SD0z4cLi20lfIgAIRn6gZjdADKuEksj6eP3
 nImExsEsD/Vi8g+5FsA==
X-Authority-Analysis: v=2.4 cv=aognmiZV c=1 sm=1 tr=0 ts=6b22864b cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=HryH9IApphu4zBO_ZgQA:9 a=QEXdDO2ut3YA:10
 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-ORIG-GUID: ywjIltiLHQOKuFJW3gSMeJQmxXAJMaCo
X-Proofpoint-GUID: ywjIltiLHQOKuFJW3gSMeJQmxXAJMaCo
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 phishscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 impostorscore=0 malwarescore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160050
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Sumit,

On 12/16/2026 5:27 PM, Sumit Garg wrote:
> On 2026-11-16 17:00 +0530, Balaji Selvanathan wrote:
>> Add the GCC clocks and power domain needed to bring up the USB2 (HS
>> only) controller.
>>
>> Signed-off-by: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
>> ---
>>   drivers/clk/qcom/clock-sa8775p.c | 17 +++++++++++++++++
>>   1 file changed, 17 insertions(+)
>>
>> diff --git a/drivers/clk/qcom/clock-sa8775p.c b/drivers/clk/qcom/clock-sa8775p.c
>> index fa341d05f69..322bb3059b0 100644
>> --- a/drivers/clk/qcom/clock-sa8775p.c
>> +++ b/drivers/clk/qcom/clock-sa8775p.c
>> @@ -17,6 +17,8 @@
>>   
>>   #define USB30_PRIM_MOCK_UTMI_CLK_CMD_RCGR	0x1b040
>>   #define USB30_PRIM_MASTER_CLK_CMD_RCGR		0x1b028
>> +#define USB20_MOCK_UTMI_CLK_CMD_RCGR		0x1c040
>> +#define USB20_MASTER_CLK_CMD_RCGR		0x1c028
>>   #define USB3_PRIM_PHY_AUX_CMD_RCGR		0x1b06c
>>   
>>   #define UFS_PHY_AXI_CLK_CMD_RCGR		0x8302c
>> @@ -121,6 +123,15 @@ static ulong sa8775p_set_rate(struct clk *clk, ulong rate)
>>   				     5, 0, 0, CFG_CLK_SRC_GPLL0, 8);
>>   		clk_rcg_set_rate(priv->base, USB3_PRIM_PHY_AUX_CMD_RCGR, 0, 0);
>>   		return rate;
>> +	case GCC_USB20_MOCK_UTMI_CLK:
>> +		WARN(rate != 19200000, "Unexpected rate for USB20_MOCK_UTMI_CLK: %lu\n", rate);
>> +		clk_rcg_set_rate(priv->base, USB20_MOCK_UTMI_CLK_CMD_RCGR, 0, CFG_CLK_SRC_CXO);
>> +		return rate;
>> +	case GCC_USB20_MASTER_CLK:
>> +		WARN(rate != 120000000, "Unexpected rate for USB20_MASTER_CLK: %lu\n", rate);
>> +		clk_rcg_set_rate_mnd(priv->base, USB20_MASTER_CLK_CMD_RCGR,
>> +				     9, 0, 0, CFG_CLK_SRC_GPLL0, 8);
>> +		return 120000000;
> Why not just return rate here like you do above?

Pls find v2 here with this addressed: 
https://lore.kernel.org/u-boot/20261216-sa8775p-usb2-clocks-v2-1-eeb8c56add15@oss.qualcomm.com/

Regards,

Balaji

>
> -Sumit
>
>>   
>>   	case GCC_UFS_PHY_AXI_CLK:
>>   		freq = qcom_find_freq(ftbl_gcc_ufs_phy_axi_clk_src, rate);
>> @@ -159,6 +170,11 @@ static const struct gate_clk sa8775p_clks[] = {
>>   	GATE_CLK_POLLED(GCC_AGGRE_USB3_PRIM_AXI_CLK, 0x1b084, BIT(0), 0x1b084),
>>   	GATE_CLK_POLLED(GCC_USB30_PRIM_SLEEP_CLK, 0x1b020, BIT(0), 0x1b020),
>>   	GATE_CLK_POLLED(GCC_USB30_PRIM_MOCK_UTMI_CLK, 0x1b024, BIT(0), 0x1b024),
>> +	GATE_CLK_POLLED(GCC_CFG_NOC_USB2_PRIM_AXI_CLK, 0x1c060, BIT(0), 0x1c060),
>> +	GATE_CLK_POLLED(GCC_USB20_MASTER_CLK, 0x1c018, BIT(0), 0x1c018),
>> +	GATE_CLK_POLLED(GCC_AGGRE_USB2_PRIM_AXI_CLK, 0x1c05c, BIT(0), 0x1c05c),
>> +	GATE_CLK_POLLED(GCC_USB20_SLEEP_CLK, 0x1c020, BIT(0), 0x1c020),
>> +	GATE_CLK_POLLED(GCC_USB20_MOCK_UTMI_CLK, 0x1c024, BIT(0), 0x1c024),
>>   	GATE_CLK_POLLED(GCC_USB3_PRIM_PHY_AUX_CLK, 0x1b05c, BIT(0), 0x1b05c),
>>   	GATE_CLK_POLLED(GCC_USB3_PRIM_PHY_COM_AUX_CLK, 0x1b060, BIT(0), 0x1b060),
>>   	GATE_CLK(GCC_USB3_PRIM_PHY_PIPE_CLK, 0x1b064, BIT(0)),
>> @@ -284,6 +300,7 @@ static const struct qcom_reset_map sa8775p_gcc_resets[] = {
>>   
>>   static const struct qcom_power_map sa8775p_gdscs[] = {
>>   	[UFS_PHY_GDSC] = { .reg = 0x83004, .flags = RETAIN_FF_ENABLE | POLL_CFG_GDSCR },
>> +	[USB20_PRIM_GDSC] = { .reg = 0x1c004, .flags = RETAIN_FF_ENABLE | POLL_CFG_GDSCR },
>>   	[USB30_PRIM_GDSC] = { .reg = 0x1B004, .flags = RETAIN_FF_ENABLE | POLL_CFG_GDSCR },
>>   };
>>   
>>
>> ---
>> base-commit: 6487c50b8a40f2668ab98a892b9300ad5c181f38
>> change-id: 20261116-sa8775p-usb2-clocks-a6a86451e79a
>>
>> Best regards,
>> -- 
>> Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
>>
>>
>>
