Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6622606A31A
	for <u-boot@archiver.kernel.org>; Sat, 12 Dec 2026 03:57:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=VG0qKEhp;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VoyqA2+F;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fWiMZBb/
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id B205781339;
	Sat, 12 Dec 2026 03:57:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id McQlsCqDc2Ff; Sat, 12 Dec 2026 03:57:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B0B0681EAA
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797047857;
	b=dHmot40HpFvQt+ACehKSoSGYyp+s8pzb+jGrsRxEwcXBzEr3rtF1nP9Rw0yikL4kohXh
	 WU/Ir1vo58ERInAD8mmL1T/Dx9r+yIndq3xHLhUMLtNW6kqZCPxVaDAYOMAOHQxU047Kv
	 3Wu0Pv8iecpKEcQCH7UXVtncieBWbvDzZI6cJkYKPcq2rCLmwfzNYk48xHb1464030hia
	 5K+FJxeYGRHjmMKDJdEBz3qi5jHWMKAbvkJ7N38Cyou5BbEddGMbUM5a8pIdfvJSmg3AN
	 rltAlPGvttPxhATLgqBvG2KnnQbpCvblQ/whGjw/te6XWGunmKsm0u+4LAC4zJWusvA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797047857;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=6bd0f7CV5LEgiqqnqTT/hJG/GdqMx/Dx0CKPieq+XM0=;
	b=VHsB4OcC76dn/OzfdZn0y+v/Tr8v5UXMtC4u0a7rdUSxF6u6SKoLm8WSl/UN9Y7qkb7i
	 Bd2mQ/lQUCBRmhUMFE4JQmILt9t35zMIPC6F7vDOtrABoYJuPDH8kCC0I2ZHGK5oUAPQa
	 xWbzSLKlOVdEPsys1Dp83sYeholRXUNiHcBSDXgunvi/nCQzcK7YS/xGpMQjwzxyKbZMX
	 b1Zpv1VRfHpcpuEp6DL+50DcAAFwvX/rGhUt3e7Zu9FYyb8OuotcylOEpLFNNIS+AsQSL
	 xjGMpSfpiE6cGyVbBDjowunZVib33WvmtnC3S2YcHyEImWnn84lhyflOByWsGoVJpBQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797047857;
	bh=6bd0f7CV5LEgiqqnqTT/hJG/GdqMx/Dx0CKPieq+XM0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=VG0qKEhpr0D2B//Y6evtVZsc+lOK66HtWRTag/qMOEUq4nY8HxQUddmyAImtsN9YJ
	 VsuMoaZuVIKznaz6ftWWZ5F5PEpFkgxoSBmh1vye4AwxXBxYak1vzXnQPa4OEi9i4l
	 D7RpD5uN0sUATPN6dzuLbcY3Szv7s5W4JugtfTOC7RYlIgvBbFonebA5D6iDcAUZr3
	 BLtpJaXWK8XX0iTQmyLIzLmheZFKaO3pY8eDZKiSNGX6C8EO9aVw1mCDShNjuQJ7fB
	 xQgv8SEfRihqxkgAqxDMh5hrKHDd0xEw8ca9/UXBdXHSupEl/Vr96cumqTdSodbqXz
	 TTeWIv3kjoy2A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B0B0681EAA;
	Sat, 12 Dec 2026 03:57:37 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 528431BF
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 03:57:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 344BD40CB3
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 03:57:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DVVB81YoKHPq for <u-boot@lists.u-boot-project.org>;
 Sat, 12 Dec 2026 03:57:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 21DD140CB1
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=205.220.168.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.168.131;
 helo=mx0a-0031df01.pphosted.com; envelope-from=urvashi.sharma@oss.qualcomm.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com
 header.a=rsa-sha256 header.s=qcppdkim1 header.b=VoyqA2+F; 
 dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=fWiMZBb/
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 21DD140CB1
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 03:57:32 +0000 (UTC)
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BC1SiPe3792934
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 03:57:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=6bd0f7CV5LE
 giqqnqTT/hJG/GdqMx/Dx0CKPieq+XM0=; b=VoyqA2+FIYBks/w1XkHv444RV+v
 dUyYkm6TPztMgFd59QeKQBzR6JMyRpGKaBnFenf/dGbPj/Cvd8G4vowXJ/unRLwO
 +qe2aUvqvWxfnQQwfuC6EDZKh8PmD5JRgJbMvwXDhSKalbZRI/r9vy0VV0r5fvLG
 EHvS6k6z8SiEZyelUDrgFhG6y2rEEz6lznPhNwhs/bso38jP7ISFoxk7KXDkLaUQ
 6BHFcRhAxY14AdIYJ/W6X7JPo8F+gXfVrgavzSqlIFREFHzCMq9kuU8AOaBCAON7
 wxjkYay/GMpSJ1OPD7K3OcIglwEhIKZhg+EDd26Wy/srEceEO0DEi2hDPyg==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com
 [74.125.82.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgrngs5cy-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 03:57:32 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id
 5a478bee46e88-38355b03cb8so1703819eec.0
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 19:57:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797047851; x=1797652651;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=6bd0f7CV5LEgiqqnqTT/hJG/GdqMx/Dx0CKPieq+XM0=;
 b=fWiMZBb/VKqlXyN0SQataMKkIBaAyWaz0VQjKCUhqOXMja3lqbZl9swapC/+lSFPPz
 HdiXX/pH5ECBaC8dK2QFLB3K04/RbKk12A31WqFcx6IzBvkbHmhcAaDLGg+ebyh2WZk2
 WQcGUNIVZbbFH98l79w6bxe7zw9+HfA6ORoLBTINVs0PQYQb2kVWpK9yjskuDYsv1y0z
 Bd8BEw4Ob3iW+AWPFB9ig7cAK/xvy8eoi7UNcYvctd4exXM+FwHhWohXHZ/mKLKp/ej9
 1FgHbinVKJVNtwjc6Y39N8bhYbHEpz4zJ4HbXOFoZ8KmkT3ql2J73Pot6swtho7wTKrO
 tyTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797047851; x=1797652651;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=6bd0f7CV5LEgiqqnqTT/hJG/GdqMx/Dx0CKPieq+XM0=;
 b=tsxuo6ep1LC5iTCT0b79/j7scl/+6Eai2qfYYDcB+L2pMDZosui/3wiMe4IfGAVYzf
 W/wBoZXY7R58DT7hwqze65det5wXPVgo0fmNvf6EhI6gFY6pmeY69eTh8jEuB3aIZzJO
 kxD1zH19p2M77rHpqg3xXrVKmHulnhesB6PEBM9f6W0t2klOEayDxFSR1bT0YKO0ENAb
 AMu+67kmNuJqTHiHNx/sxPtzhOWkMfwSBHfDtNwLaVYR50WiyZxAkCYXW+eiYPalSZKF
 0IO+QTxFPtuRGUVgMavbosfg+sruwYxpOpRo/qVahJ0rTY+ElnNgbgEawvHhxV57hkhr
 vnqQ==
X-Gm-Message-State: AB4q+uF5MCXkNSkjg0MyX3K6M4lo9gomD58/KXKpgQSMqh90/7Dxdjcp
 3xqLibprbkZ/Y0g45EFYfdodvPKfmt0CoSikJx6vgNNySgeniery57vRvk2ARk65zUWV15c46nd
 59c6i4OMwF6Tzh6OEju1uETDiufSBNNyEqpva0o5YnFRV6VPZsq0YeZeblnTOmx6hVO+wMjn7FB
 ZAuBo=
X-Gm-Gg: AZFdTZeG7S43Q+zZ89Y8s1s5EAy3/TDpb7X9w8BzZY2JhGC16FMEZC7bds/0fBtGgSV
 X0szTT8cGGsK0i1sA0SOpAzkts3VZaTgUMCd6pLICcdALTdOghnbBmKXGpaorwmVEqsDkEzetSe
 BiahimU2Eyxp+8mbQL6Uojd/9sQ3L1YaUlSy8kJtY3bDRadydqdWfHaLo8dvKkh+KNUlFBlt435
 cklGi3tbpy0I1MMmaqCa37zhWzB4nWtHD+zSvvctLKwgEdi+OD3VtO7F58ktznjktBMSq5JR8Z/
 kdrNBtZ4+RZeA7UAni6qXH6lvXa1pea3wfSaGXKo0TYkhYhzsmQeskGjJYWRtZmawkLjLfToxqb
 ax3frS2I1wNnmOUqhUzggwRGSNURPlBdk9lW16yu3LGi6PYXfQCd1CTWj2vWlXHVYb8ePAXa9iG
 sP4YJgeQl3p/rCaFiBxM3i+/8ChlBgRw==
X-Received: by 2002:a05:7300:188b:b0:386:a8a1:9855 with SMTP id
 5a478bee46e88-389e3456a5amr5020529eec.1.1797047851342; 
 Fri, 11 Dec 2026 19:57:31 -0800 (PST)
X-Received: by 2002:a05:7300:188b:b0:386:a8a1:9855 with SMTP id
 5a478bee46e88-389e3456a5amr5020511eec.1.1797047850847; 
 Fri, 11 Dec 2026 19:57:30 -0800 (PST)
Received: from hu-urvashis-lv.qualcomm.com (Global_NAT1.qualcomm.com.
 [129.46.96.20]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b622068289sm1992282c88.1.2026.12.11.19.57.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 19:57:30 -0800 (PST)
From: Urvashi Sharma <urvashi.sharma@oss.qualcomm.com>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Bhupesh Sharma <bhupesh.linux@gmail.com>,
 Neha Malcom Francis <n-francis@ti.com>,
 Digant Shah <digant.shah@oss.qualcomm.com>,
 Bhaskar Valaboju <bhaskar.valaboju@oss.qualcomm.com>
Subject: [RFC PATCH 3/3] ufs: add scatter-gather read support
Date: Fri, 11 Dec 2026 19:57:19 -0800
Message-Id: <20261212035719.878297-4-urvashi.sharma@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261212035719.878297-1-urvashi.sharma@oss.qualcomm.com>
References: <20261212035719.878297-1-urvashi.sharma@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDAxNSBTYWx0ZWRfXwvkNKXiWBgY/
 mQ+R15ivvsX9KZ3QTMrGFLzhqvONy/yt2RtCNpuskdhJiDsDofLv6aV9Qdz54F77Wo95ZpdRm+w
 23poYyDfbaYVvdkpGjhTFd33QlREoE8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDAxNSBTYWx0ZWRfXya5HdZKfEOl0
 UW/CMCpEtsCS0A6V+OhrZ+WFIKwx0JQ6QEUJnW2e9m6v9O0PJN+ye4dxvolneuJlH2/kXe7pPrQ
 VYHMts33+mmC9ccj1grnsCp4KZfeSDk6xkl574LzKGaMQkwdGRdp2L8FdDFxHqL6ZNowd8t1BL0
 NPq5+8x7jP2/T7k9dZ6e4rOkH4mMFhRvGoZwHt37LAwCctr2eKU0wisZrnIaPyUOVOjzvEQyBKp
 QlCCnGP0bafEf0m0+Con/Jd8yrSuMHCIBGUolLoZ8AhA3GLLzcp5Jr1LADed/hfyhlYARWe7kkN
 Nm51xzvwp5TClThQk3cDujp8Wv13G8O3zRcQ6lRCz/hCWmKjxfiBgT7VxmeOg9sihZlLorjlpsL
 7l39YxJ86ECzr9gns/t6WKlZq1To+XIliF6+C4WB7wVPy87ngBsWFA87BpavIDxNFRgxCjGgpwz
 DAYBkwQn5YbJZsM/pxw==
X-Authority-Analysis: v=2.4 cv=BeFNQbt2 c=1 sm=1 tr=0 ts=6b1cc62c cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=TslIWv8Q_k5keKgfKmsA:9 a=O8hF6Hzn-FEA:10 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-ORIG-GUID: a-O6A3w4ll-wzcbXU23URE7ACln33DIb
X-Proofpoint-GUID: a-O6A3w4ll-wzcbXU23URE7ACln33DIb
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 spamscore=0 adultscore=0 lowpriorityscore=0
 malwarescore=0 priorityscore=1501 bulkscore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120015
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

UFS describes the data buffers for a command with a PRDT, which can
already hold more than one entry. So far only a single contiguous
buffer is ever described, which means reading a block range into
several buffers needs one command per buffer.

Build the PRDT from the scatter-gather list when the command carries
one. Each buffer contributes one or more entries, long buffers are
split as before, and the list is rejected with -EOPNOTSUPP if it
needs more entries than the PRDT holds, or if a buffer lies above the
32-bit boundary on controllers with
UFSHCD_QUIRK_BROKEN_64BIT_ADDRESS. In both cases the block uclass
falls back to reading one buffer at a time.

Cache maintenance follows the list rather than the single pdata
range: each buffer is flushed before the command is sent and
invalidated once it completes. Commands without a list keep using the
existing path. The capability is reported to the SCSI layer in
ufshcd_probe() so it only issues such commands when they can be
handled.

Signed-off-by: Urvashi Sharma <urvashi.sharma@oss.qualcomm.com>
---
 drivers/ufs/Kconfig      |  8 +++++
 drivers/ufs/ufs-uclass.c | 75 ++++++++++++++++++++++++++++++++++++++--
 2 files changed, 80 insertions(+), 3 deletions(-)

diff --git a/drivers/ufs/Kconfig b/drivers/ufs/Kconfig
index 49472933de3..df6502807c0 100644
--- a/drivers/ufs/Kconfig
+++ b/drivers/ufs/Kconfig
@@ -8,6 +8,14 @@ config UFS
 	  This selects support for Universal Flash Subsystem (UFS).
 	  Say Y here if you want UFS Support.
 
+config UFS_SCATTER_GATHER
+	bool "Scatter-gather read support for UFS"
+	depends on UFS && BLK_SCATTER_GATHER_READ
+	help
+	  Build one PRDT entry per destination buffer so that blk_read_sg()
+	  reads into all buffers with a single UFS command. Without this,
+	  blk_read_sg() falls back to one read per buffer.
+
 config UFS_AMD_VERSAL2
 	bool "AMD Versal Gen 2 UFS controller platform driver"
 	depends on UFS && ZYNQMP_FIRMWARE
diff --git a/drivers/ufs/ufs-uclass.c b/drivers/ufs/ufs-uclass.c
index 6a51f337e47..2d5efbd7db1 100644
--- a/drivers/ufs/ufs-uclass.c
+++ b/drivers/ufs/ufs-uclass.c
@@ -778,6 +778,20 @@ static void ufshcd_cache_invalidate(void *addr, unsigned long size)
 	invalidate_dcache_range(start_addr, end_addr);
 }
 
+/**
+ * ufshcd_sg_cache_invalidate - Invalidate cache for scatter-gather buffers
+ *
+ * Invalidate cache for each buffer in the list.
+ */
+static void ufshcd_sg_cache_invalidate(struct blk_sg_list *sgl)
+{
+	unsigned int i;
+
+	for (i = 0; i < sgl->count; i++)
+		ufshcd_cache_invalidate(sgl->entries[i].addr,
+					sgl->entries[i].len);
+}
+
 /**
  * ufshcd_prepare_req_desc_hdr() - Fills the requests header
  * descriptor according to request
@@ -1656,6 +1670,50 @@ static void prepare_prdt_table(struct ufs_hba *hba, struct scsi_cmd *pccb)
 	ufshcd_cache_flush(req_desc, sizeof(*req_desc));
 }
 
+static int prepare_sg_prdt_table(struct ufs_hba *hba, struct scsi_cmd *pccb)
+{
+	struct utp_transfer_req_desc *req_desc = hba->utrdl;
+	struct ufshcd_sg_entry *prd_table = hba->ucd_prdt_ptr;
+	struct blk_sg_list *sgl = pccb->sgl;
+	int table_length = 0;
+	ulong len, chunk;
+	unsigned int i;
+	u8 *buf;
+
+	for (i = 0; i < sgl->count; i++) {
+		buf = sgl->entries[i].addr;
+		len = sgl->entries[i].len;
+
+		if ((hba->quirks & UFSHCD_QUIRK_BROKEN_64BIT_ADDRESS) &&
+		    upper_32_bits((uintptr_t)buf + len - 1)) {
+			dev_dbg(hba->dev, "Buffer above 32bit boundary %p\n",
+				buf);
+			return -EOPNOTSUPP;
+		}
+
+		ufshcd_cache_flush(buf, len);
+
+		while (len) {
+			if (table_length == MAX_BUFF) {
+				dev_dbg(hba->dev, "Too many PRDT entries\n");
+				return -EOPNOTSUPP;
+			}
+
+			chunk = min_t(ulong, len, MAX_PRDT_ENTRY);
+			prepare_prdt_desc(hba, &prd_table[table_length++], buf,
+					  chunk - 1);
+			buf += chunk;
+			len -= chunk;
+		}
+	}
+
+	req_desc->prd_table_length = cpu_to_le16(table_length);
+	ufshcd_cache_flush(prd_table, sizeof(*prd_table) * table_length);
+	ufshcd_cache_flush(req_desc, sizeof(*req_desc));
+
+	return 0;
+}
+
 static int ufs_scsi_exec(struct udevice *scsi_dev, struct scsi_cmd *pccb)
 {
 	struct ufs_hba *hba = dev_get_uclass_priv(scsi_dev->parent);
@@ -1665,13 +1723,23 @@ static int ufs_scsi_exec(struct udevice *scsi_dev, struct scsi_cmd *pccb)
 
 	ufshcd_prepare_req_desc_hdr(hba, &upiu_flags, pccb->dma_dir);
 	ufshcd_prepare_utp_scsi_cmd_upiu(hba, pccb, upiu_flags);
-	prepare_prdt_table(hba, pccb);
 
-	ufshcd_cache_flush(pccb->pdata, pccb->datalen);
+	if (IS_ENABLED(CONFIG_UFS_SCATTER_GATHER) && pccb->sgl) {
+		int ret = prepare_sg_prdt_table(hba, pccb);
+
+		if (ret)
+			return ret;
+	} else {
+		prepare_prdt_table(hba, pccb);
+		ufshcd_cache_flush(pccb->pdata, pccb->datalen);
+	}
 
 	ufshcd_send_command(hba, TASK_TAG);
 
-	ufshcd_cache_invalidate(pccb->pdata, pccb->datalen);
+	if (IS_ENABLED(CONFIG_UFS_SCATTER_GATHER) && pccb->sgl)
+		ufshcd_sg_cache_invalidate(pccb->sgl);
+	else
+		ufshcd_cache_invalidate(pccb->pdata, pccb->datalen);
 
 	ocs = ufshcd_get_tr_ocs(hba);
 	switch (ocs) {
@@ -2189,6 +2257,7 @@ int ufshcd_probe(struct udevice *ufs_dev, struct ufs_hba_ops *hba_ops)
 	scsi_plat->max_id = UFSHCD_MAX_ID;
 	scsi_plat->max_lun = UFS_MAX_LUNS;
 	scsi_plat->max_bytes_per_req = UFS_MAX_BYTES;
+	scsi_plat->sg_supported = IS_ENABLED(CONFIG_UFS_SCATTER_GATHER);
 
 	hba->dev = ufs_dev;
 	hba->ops = hba_ops;
-- 
2.34.1

