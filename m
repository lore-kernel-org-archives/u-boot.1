Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C853606A325
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 16:53:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Vs7M+QJP;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HPASYU06;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gUIDy5Qw
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0214960B13;
	Thu, 10 Dec 2026 16:53:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oaLzlNANeXeG; Thu, 10 Dec 2026 16:53:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3B84060B01
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796921598;
	b=XZAHKJWhcUy4KSSN1bn4LoIGwM2sD0vDyUh5Hf6RTS5/8m3B2axNlG+IHuegYbC9Oy/x
	 ghT+OxZFraNri4W5vjVDNNWwk0/Q/vGT3UXEsscUd9QjpDG0tunkeZuPbm0PIh21qk8sp
	 rwg6EpTCnsu9TXl5b8wl9KVzATsHYoZ0GGDUxEdFKd8XxHfESyaM+i33/MljMHA/7QktF
	 UaawqEQm+dRmX+AjBN9pIiE5flhuNscaCyEg7tvafNP1fDLl6Omjz+9VXlt3mMHbiBgNP
	 TCnNpyTm1Xm5TNCEDnHeSsxZ9jWJ/Ldu8LWMOF+zXFwvnRBrv4uuQflfJTpGZIILevw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796921598;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Rtyz8Mc1dW6Id/0oBAlc24PW+mnfHQMD62Xy57kvSgQ=;
	b=Au7zQ8Bw3XrbL9W6P03KRJmX3V1J/9C6QetoX4SCFVX5kaW/e7xUCwA02E/j0njWjbTx
	 +6f9oReftmWw1h4x2PGnNM84jPiX8uehoS2GPnBBFCe8uTkrUqduonD+k00q/ZpV0QkBY
	 VfN0qWlTCsEi7GDjzgnpu9sJWsKuDPP7WLpobL9VbooM0pr/PL7JDkfRHHsTFiFwRhkoN
	 bkPddvtr53Pwl7e9EoKw2CBrwtZuIZbNot1lO/pYuVVKdQ9FjDmy30wkuPbnz2j3oGKAP
	 eOTph3mNmbbiHMK5v6IeW3ZHIIGIFzvltDkcKBdCkPtOTi0MNTJU7auovFPHTMK1lcQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796921598;
	bh=Rtyz8Mc1dW6Id/0oBAlc24PW+mnfHQMD62Xy57kvSgQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Vs7M+QJP43zeOgyX3ZViPHdX+9DVCEu8e70fdXC3h0+lGFGCHFLxQoSR0E5+533FK
	 PzF4vPUsLDuZuBXC89cy87lIFIuWoj+R6+4aSQIdmJBNX5pRQtAbZ1G/pSTAuFiU+r
	 ylkWjw6XriBNlh45KqO8BUSSk3H/IomBJA2pWAZLKj42bv/Vlh3yvyeVjHgVDskbqq
	 s2dw5NeOJpzN4YIXxHS8EHOs2fC3/JnJjBxdihu/ceeOaezruA/W4GfoH1z6ESJGxZ
	 RXmatvxv2+bfM/aOa1K1eSOytXPm4uQmxp4pTz+beEcFaFuW7h6fEGca6R+O/YhfQs
	 UKC5DjoOFyAow==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3B84060B01;
	Thu, 10 Dec 2026 16:53:18 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 7E53A478
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 14:42:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 705EB40B57
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 14:42:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id J_N4Sarl0TpH for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 14:42:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7457A40AC6
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=205.220.180.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.180.131;
 helo=mx0b-0031df01.pphosted.com;
 envelope-from=bhaskar.valaboju@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com
 header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1
 header.b=HPASYU06; dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=gUIDy5Qw
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 7457A40AC6
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 14:42:28 +0000 (UTC)
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BAEX26p3228420
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 14:42:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 Rtyz8Mc1dW6Id/0oBAlc24PW+mnfHQMD62Xy57kvSgQ=; b=HPASYU06E/JgAdSn
 5nrB+CYvF8vONbmd3BxCvJBLk8Xs7Sb+2sGo5KwiQluNJQ6CJbKl7U10k41XwROL
 tEiP5TDd+fTxksZxrfRunNTuKywczRVRN/Bbaq1R+dfdbFqlNGqXJyFLHEUPVd7U
 oUhn4GWOyMQk3MXKY3hsQiMlWQMCQrAkS4uPtANPfcbxfsJrDlIg+wGN4xRNH0Xi
 XRm0m9h4CAOt0BtF/lnJEztlrU1qHwKUgEy6DIpJ+D/SS9gW6LabH6zEiUyf0CEt
 oZiXpAWN4eKGqjAeVOYEwLPpdEHQrWdOyo55E5Lp3cYccoea9aE7ul83rNgjMdFE
 rUTGGg==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com
 [74.125.82.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfwxg81ev-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 14:42:27 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id
 5a478bee46e88-389adbf78b6so249035eec.3
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 06:42:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796913747; x=1797518547;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Rtyz8Mc1dW6Id/0oBAlc24PW+mnfHQMD62Xy57kvSgQ=;
 b=gUIDy5QwGfQBFgsbTLL7YPNV2N3Q5cWIczERmQA/3983bO1aKnTZill9s2NI6Ac5Lu
 g8h5/HjljUSJUW5M+XolkLymeJsF8aHJyGE36sKOx038xKWfSlwbCZY87R6/hu0b3+YU
 +s0IFLptVyqbYF4dOriIE07NeD7IJK6ee3on/eKkQMzHUyvdNMfWmudQeg4Lu9meg/Kh
 9JF4iFh9Ep+cBCNugzOx5DZPbc/1/MEeOaxGuuX+DvMrh6AJ2kx095qiGhz1UrviMlwG
 GEXGr5fglTuvsojvChu7vUIuj3ehN0laO3wxrKAfeG4A5jZgZ8Rvl8sbm4ISe82Lp8cS
 0kuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796913747; x=1797518547;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Rtyz8Mc1dW6Id/0oBAlc24PW+mnfHQMD62Xy57kvSgQ=;
 b=mvyc4aPlPPJ2PTWnZ8vCbC8/OYdYUs6uU92OD6/l9T38BnUJEqmauhZi5XJk9VfOOp
 MeWmuwbWGR0W/EumkWtR2WqsdWB0Pr66S9oCWDuu9+++eq33CTh1FiHHocOm2zfEEMKp
 ePtt9/+7k34WADR/q5/zvMtyiB5msSR2vMyn4vXmsdD//U63zXIBFDoLZ1s2E3WDJ84j
 yYYs5oY9t7P0YI28dH7gBQ2w4i/OochEzzfdTzucf6qDlF6xIpNLMZU3CNlzuF1wy50B
 XBL6GGu+QN/89OiGz2mYUZepXD4Jyw0ht5qYjMqxMdBvet7DGYATygX7zzXy9Ea1n+Pm
 2wfw==
X-Gm-Message-State: AB4q+uG2ckmdqObuTLxuZMHVT91XJL+dxpi9A9RIiK9lRq1qbfOa8K7d
 2Kmd/fMDfvLI1icUunpboIkQmfplO9OwkApJ4ymrSzgkOi/9grrLP3f/Rf3H+URFui7IzllMByd
 0Cmrt8IGMW0F13otvHUxolTVVirXNY2znb2W6Q2X7xKWn7LwlgkBOK9jIpKzqd5u5pootI2M=
X-Gm-Gg: AZFdTZecZb8YgVLMeLLwGL24DV1oR5O2PquP09JJqy046gX5b4HlgkAKV1jbFDHNKWd
 u9k/f6xDYCUr4CoGdqQUVSr74rN7ahiE+WEkWxbFPxTIt/rdkqQre28mHDiC1K+OeD0Olnbm2KJ
 QgpFz9XardHn9C7GYzSLnPtLrKmZlwwI8TbHE1VcRybNda+22obo4p2ErDWWORgluz2w0/kvKTl
 np3t0+r8GCAo6oU7v2PN1hZkJycQfX/oRQ79ISxVnEvKTANQM7Z+3/oX1XrQzuzsE7oZ0nHGjnR
 D2Qcy7JhiSYeEVGmNJ0+AxwPVAfJfhtHendU351FBQBs4MtgbzhATySgdX+dnukvCtkTDfnYcAv
 EzJOoy7zHavcs8iPOivPzM3yTytfDFfw5R9FsKNb2Zu6ijx2jl/EADrJzWH22Edr7F1A4MVYT8E
 lQxGKDX9q74BQ=
X-Received: by 2002:a05:693c:20c1:10b0:35f:ea17:d171 with SMTP id
 5a478bee46e88-389c3bd3cdemr6883809eec.2.1796913746759; 
 Thu, 10 Dec 2026 06:42:26 -0800 (PST)
X-Received: by 2002:a05:693c:20c1:10b0:35f:ea17:d171 with SMTP id
 5a478bee46e88-389c3bd3cdemr6883778eec.2.1796913746158; 
 Thu, 10 Dec 2026 06:42:26 -0800 (PST)
Received: from bhaskar-desktop.localdomain ([106.222.234.76])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389befc8e83sm17714876eec.26.2026.12.10.06.42.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 06:42:25 -0800 (PST)
From: Bhaskar Valaboju <bhaskar.valaboju@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 14:42:12 +0000
Subject: [PATCH v4 1/5] ufs: check ufshcd_send_command() result in
 ufs_scsi_exec()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-ufs-mcq-v4-1-65b56cb79cf3@oss.qualcomm.com>
References: <20261210-ufs-mcq-v4-0-65b56cb79cf3@oss.qualcomm.com>
In-Reply-To: <20261210-ufs-mcq-v4-0-65b56cb79cf3@oss.qualcomm.com>
To: u-boot@lists.u-boot-project.org, Sumit Garg <sumit.garg@kernel.org>,
 u-boot-qcom@groups.io
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
 Bhupesh Sharma <bhupesh.linux@gmail.com>,
 Neha Malcom Francis <n-francis@ti.com>, Tom Rini <trini@konsulko.com>,
 Julien Stephan <jstephan@baylibre.com>,
 Macpaul Lin <macpaul.lin@mediatek.com>,
 =?utf-8?q?=C5=81ukasz_Majewski?= <lukma@nabladev.com>,
 Marek Vasut <marek.vasut+renesas@mailbox.org>,
 Padmarao Begari <padmarao.begari@amd.com>,
 Casey Connolly <casey.connolly@linaro.org>,
 Gopinath Sekar <gopinath.sekar@oss.qualcomm.com>,
 Jorge Ramirez-Ortiz <jorge.ramirez@oss.qualcomm.com>,
 Federico Amedeo Izzo <federico@izzo.pro>, Johan Jonker <jbx6244@gmail.com>,
 Bhaskar Valaboju <bhaskar.valaboju@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1NyBTYWx0ZWRfX8Mo8xKDeal9j
 327KDSUrX5QIsmd/uUwHXvX5If+ybsMm1faN0c0YnaTV/4gGHzTVBPGwL1uihEOKIb4rP4T5xlx
 sTZjq3PUzoZlOWle4XM5GpmyaQGV7hkWTRrWpsTdloMzn2ooOBK1oDjUO08fOCxp0ZSJUURlXMu
 vp/Ig9DeTjhhi9Vbx13xMmIxSFURG6V9L5uGuzxF+JDP1E9XMlzFfNNu805dFgCzt/NmynbOWQB
 AQHnqJBSrJuE9+pHCErc/lRr3DG8Nhv7Y0E6QiB5GV5z3TSRWWXF9q85qKD44yidIpstH9ePQ6y
 5p8DAz3hY6qbACYHDhLNSrV/X/H8FUuKuTlpp4CQYmfR44YtUY2z60hQMFjGH1oVBBs7w3lV0km
 378sDIAY6tCxvaWxuALlJKfY8MPfcJ53Pwnak/0o2xrCG8r8sRBjlD2+5FbZSd5gVlx7MMtV4Hu
 7iEk3I3U2rM4Zv93S3A==
X-Authority-Analysis: v=2.4 cv=RaYFmFtv c=1 sm=1 tr=0 ts=6b1aba53 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ouec130AJoygNlaUURN6KQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=KKAkSRfTAAAA:8 a=txRQ2qCRjttn7zZgXdoA:9 a=QEXdDO2ut3YA:10
 a=O8hF6Hzn-FEA:10 a=scEy_gLbYbu1JhEsrz4S:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: -3nJoi-hvUrVrW4tSDRblqxd4wVzHkPJ
X-Proofpoint-GUID: -3nJoi-hvUrVrW4tSDRblqxd4wVzHkPJ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1NyBTYWx0ZWRfXyliefkFjkys1
 rKZAzdGwB47fV6nMibiE13ErFNKBhRn4QwmBbXo3LSqwhvajRi6yryn2gpyjH4PE+FbfsRamKsA
 1iowzsXQPoCEIN7XxrPqEfUfPgNZaf4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 phishscore=0 clxscore=1015 impostorscore=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 malwarescore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100057
X-Mailman-Approved-At: Thu, 10 Dec 2026 16:53:15 +0000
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

ufs_scsi_exec() ignores the return value of ufshcd_send_command() and
goes on to decode the OCS and response UPIU of a command that may
have timed out or hit a controller error. The failure then only
surfaces indirectly, as "Unexpected request response code" or as an
OCS error, and the real cause (-ETIMEDOUT or a fatal error status) is
lost.

Return the error from ufshcd_send_command() directly, as
ufshcd_exec_dev_cmd() already does.

Signed-off-by: Bhaskar Valaboju <bhaskar.valaboju@oss.qualcomm.com>
Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 drivers/ufs/ufs-uclass.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/ufs/ufs-uclass.c b/drivers/ufs/ufs-uclass.c
index 2ca4fb2a020..1fb1b4bfae2 100644
--- a/drivers/ufs/ufs-uclass.c
+++ b/drivers/ufs/ufs-uclass.c
@@ -1679,6 +1679,7 @@ static int ufs_scsi_exec(struct udevice *scsi_dev, struct scsi_cmd *pccb)
 	u32 upiu_flags;
 	int ocs, result = 0;
 	u8 scsi_status;
+	int err;
 
 	pccb->status = 0;
 	pccb->sensedatalen = 0;
@@ -1689,7 +1690,9 @@ static int ufs_scsi_exec(struct udevice *scsi_dev, struct scsi_cmd *pccb)
 
 	ufshcd_cache_flush(pccb->pdata, pccb->datalen);
 
-	ufshcd_send_command(hba, TASK_TAG);
+	err = ufshcd_send_command(hba, TASK_TAG);
+	if (err)
+		return err;
 
 	ufshcd_cache_invalidate(pccb->pdata, pccb->datalen);
 

-- 
2.53.0

