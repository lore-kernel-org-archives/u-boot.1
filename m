Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DA24606A684
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 12:50:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=sqyGhHTt;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mBrH+rxS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eTxUEtbr
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5053C403AE;
	Tue,  8 Dec 2026 12:50:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id g-lHJOv0jwDF; Tue,  8 Dec 2026 12:50:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9D67D4041A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796734216;
	b=Xswc0gxNJW+xOdoocxTH29YFAtNQ/RTDM4WWNHJj4Onht93G/fFa63pgZ+zNhO0GMnVU
	 kwiWeKuH5aolUQayRBSTjrzxCLxH5LYP9FSC7AYs6uXhxi2qPCf5oMCubcqmazJEAWifk
	 w0S/GfSiWyOaIwRRrpXjd7Un6DpuqZj07uZ81re1xT7tXkd53lT0KvGHA3zTRMFsNA5Un
	 7YJh7UZz8MvHgJrfOQyM2yYKW/88s+jBhIvMLEKGctAJN0apR5zEPHbRp2chvYRreG7z+
	 gHr2F6nCZtpmBPKYRFvhIMHu58jT0Ez8gE47gj888o3A7zO4F7hcM9ux7k60v5Cj9WA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796734216;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:In-Reply-To:References:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:Date:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=wAxI05Xjiq950QBvhsslnnA5tnNE155rAUPK0QpB94Y=;
	b=cRGMmJaJy1U4NB//Fx45+4IUPr4LH1hlbvFHWZZr6drwbRRo8gO2sipku1UO9m/kc4g9
	 CGnt3l6//g15W+m9U8G/yxhb5GsoKmLMRWwTMSbl91RsG14jcKDjdbidWQe/sfoh4Id//
	 Df4bAhF2qqr6pfXNimOpyDAOwHP5Rdxclhcrq9si+rUg4nn/1ia/yiJ1yHkzK2q+ARI0T
	 Ltij03fQ/RYXAdhWqBzRZ20QcUxwSJYwF05RLkPyuWzHEks3BfpioatFFWsHj5FRRnZfC
	 tnVs8P8E1lioTSFuEJBqVfZ6rMt/cLbhjWm/fOZEdpFt107nOhbKFwPvwcq1EWfy1KQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796734216;
	bh=wAxI05Xjiq950QBvhsslnnA5tnNE155rAUPK0QpB94Y=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=sqyGhHTt+HJqol8lxcVzfMXUTWNvOImAOMz7cL2gx2Xy7FsfoYpbx/ZzusigRJRal
	 /zQrus2Gg81f7nG2g4ebW4JFzWDrSdCQMiSexbsWHdHXiWJ8SG2UalZUVUxToYuXhV
	 hgi+HZNUTJ4FgXoWK0MOcVgbkwTVaWxOs1XotNe1wO62BolLSfey96pll/pyySp3zZ
	 4PWOsKwz3DBHNzxhzsAdVde8EhSxp+Obeaa3iKOO/7IWwstXWB4Ld+mJGYAtQHRrzP
	 SUhfY0HNwve8KX00wi6Bex6/v2EcerX2oU0cbA5bbH3sAPLZVBksgPZM9J5mEF2JeU
	 dxVGcmvrJ/nug==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9D67D4041A;
	Tue,  8 Dec 2026 12:50:16 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 26C9A1BF
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 06:54:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 0BF1080E1F
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 06:54:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Nlf7rlg-r5RT for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 06:54:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org AD0DE809EE
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=205.220.180.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.180.131;
 helo=mx0b-0031df01.pphosted.com;
 envelope-from=bhaskar.valaboju@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com
 header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1
 header.b=mBrH+rxS; dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=eTxUEtbr
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by smtp1.osuosl.org (Postfix) with ESMTPS id AD0DE809EE
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 06:54:38 +0000 (UTC)
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B85fn1D956176
 for <u-boot@lists.u-boot-project.org>; Tue, 8 Dec 2026 06:54:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 wAxI05Xjiq950QBvhsslnnA5tnNE155rAUPK0QpB94Y=; b=mBrH+rxSnOYAM8om
 X0XcHCrfP5TY3VjTY2SaG15jqtNyuynq4mD/WtfzZU/SrSh4Tok1A8xs12K2qgj0
 9h8Iw+XDRALAAnpxAG1bdHfag5milNyMCrpuSyiAajqi+iA9jwPMzFuZBVop/n1A
 kYZ9RX56GBv8Hze/o6Z+MIaHSgs+P1MtJEnyi66AoO8rDT2FUVf48jzgRhT4W8nC
 m8SFelqTWNTItrmpIF3rqhKi3qX2jjQXLocvgFXAfN+rEEktS+g/uhakgdlYjqxt
 K9lORyj1OkzxbcxWJLF3zDE/7dFWrGJYJotNAMMsyZtKzLxBO1/BIHfgeEyHUf4X
 EKENdw==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com
 [74.125.82.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je4hcsvvx-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Tue, 08 Dec 2026 06:54:37 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id
 5a478bee46e88-38745a7c44cso378226eec.1
 for <u-boot@lists.u-boot-project.org>; Mon, 07 Dec 2026 22:54:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796712877; x=1797317677;
 darn=lists.u-boot-project.org; 
 h=date:content-transfer-encoding:content-type:mime-version:message-id
 :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=wAxI05Xjiq950QBvhsslnnA5tnNE155rAUPK0QpB94Y=;
 b=eTxUEtbrk8vM0N+EKSnrRqt+tPk7J0/b6+DS7luF3AJVnL3+wuRu1N7UJUT8j7mdD4
 /ixx3lT22CbEa1KP1wP5KjQ2NGXSDp6vFRE1kekGxF4RLjCqktAADSm7Iq2+/KVChwms
 q/dEFZFN/tFogMePLGN9952+BQgojih5PfXTMDUjomRunKUxT8k/k1EV2Yx9MI6U5M/R
 poWMd9rUILmpIjkjlJjYri1fZLylLMR8zTecU25kDi+hsW2oBYZXyd5qLQWnEgn2/u0Y
 UAFGI36687QDJ/34cLIiRz1P9c5mZ50xZ6NcTv4clGnT8yyhyl6orjJUvP9ygwoA0/7l
 qTUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796712877; x=1797317677;
 h=date:content-transfer-encoding:content-type:mime-version:message-id
 :references:in-reply-to:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=wAxI05Xjiq950QBvhsslnnA5tnNE155rAUPK0QpB94Y=;
 b=iY9F8ls6ojm+eOp8NKNnjacMZCFn7uyhb/yJcE+0y3eO80+n7i68neR/KNjJ8xeIdz
 XSgRWYgAQCJ2WHG6L9OHdegm/zafUW6j572Pv446kIyC96FPRMCM95T8MJ1/tey4uvU+
 G3QDE50hGWFLxHvEDJw94JjdbDuq73cUyvNEXD2034up1jg0fYOOH23uJ3Um1fId8f8c
 TV/vuLM61bguoGU3MGJSTFVA5x571NQqEsbKu7t7lPzQNsJVRAUzVj428tNqmvOYU0Yu
 /x4nX4KpS0p/cBctOSeniZhWBj873SpGJiX0zXyqTKttxcjctDVgrgnnoaOw35MJxCUT
 0W0A==
X-Gm-Message-State: AB4q+uGJFHnPgcEGAOmHHy8GXMZj+pL/OEKxUJ5Sp9ylFtWSzZnpRCLa
 QaQs7cP7TlQ0KpKF+6aXgEYDT68qZ4bxUb1zs/hlWHD/WRA94nhzYilX3kFxJbnrYkXFuewgadD
 x9GPUgbPafZVdJcwmsqt7hV9rcd8RIMn3OvCSsKAav0meFtj+dB9kcCOshLNazmaliQ+q+O0=
X-Gm-Gg: AZFdTZcMGBZpBv7QRg+6rXU7wUZ6edt3/e3P/vA+d7pCS6CGdRaPUIjQflu/2HU7F2g
 iJgKNQsNOCRm9+VBd8pLnGir6omOUItZbQ0q/728nN7Q2TBCzy5rL5p4pBX1gnT/6VO0of1T75t
 TLpiz4mN7zwKCX6GXP3dbkW2dxY7GuzUWf3ppKvovjuBQkrFZOwvRztfVejHBCInn0I0IXDthHl
 pgEqrQmLIsJ582ouh6KNXlejn7dxxpTe/ObblJBXiDCHXbFsUWfb6dQFUNpJ3XnAUcQLoc6bfPQ
 UfTzhUdw7xg1Yv4BiTdbntXnaeLn4GrkH0wJqp56FkBRdR2kqLseDvE8gS7gs1Yid3yvTp0ozM3
 X/tds2iBeT7Jtpk0OJvqd+CjXFP3eXJQ9wCvV3ZaElQaq3wqV/HUY8e5+HQRkF+Queyc86XHmaj
 PelWn1KoYKD4y1
X-Received: by 2002:a05:7301:618c:20b0:384:a0cb:a6d0 with SMTP id
 5a478bee46e88-387606aed99mr16577793eec.1.1796712876440; 
 Mon, 07 Dec 2026 22:54:36 -0800 (PST)
X-Received: by 2002:a05:7301:618c:20b0:384:a0cb:a6d0 with SMTP id
 5a478bee46e88-387606aed99mr16577759eec.1.1796712875934; 
 Mon, 07 Dec 2026 22:54:35 -0800 (PST)
Received: from bhaskar-desktop.localdomain ([106.222.233.121])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-3875218bd23sm50991002eec.8.2026.12.07.22.54.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 22:54:35 -0800 (PST)
From: Bhaskar Valaboju <bhaskar.valaboju@oss.qualcomm.com>
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: u-boot@lists.u-boot-project.org, Sumit Garg <sumit.garg@kernel.org>,
 u-boot-qcom@groups.io, Bhupesh Sharma <bhupesh.linux@gmail.com>,
 Neha Malcom Francis <n-francis@ti.com>, Tom Rini <trini@konsulko.com>,
 Julien Stephan <jstephan@baylibre.com>,
 Macpaul Lin <macpaul.lin@mediatek.com>,
 =?utf-8?q?=C5=81ukasz?= Majewski <lukma@nabladev.com>,
 Marek Vasut <marek.vasut+renesas@mailbox.org>,
 Padmarao Begari <padmarao.begari@amd.com>,
 Casey Connolly <casey.connolly@linaro.org>,
 Gopinath Sekar <gopinath.sekar@oss.qualcomm.com>,
 Jorge Ramirez-Ortiz <jorge.ramirez@oss.qualcomm.com>,
 Federico Amedeo Izzo <federico@izzo.pro>, Johan Jonker <jbx6244@gmail.com>
Subject: Re: [PATCH v3 0/5] ufs: Add UFSHCI 4.0 Multi-Circular Queue (MCQ)
 support
In-Reply-To: <9a2956e4-3820-4c36-ab16-6782ed9ad1db@linaro.org>
References: <20261202-ufs-mcq-v3-0-b24e163aa980@oss.qualcomm.com>
 <9a2956e4-3820-4c36-ab16-6782ed9ad1db@linaro.org>
Message-ID: <179670946232.946949.12540608064009500109@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Date: Tue, 08 Dec 2026 06:54:29 +0000
X-Authority-Analysis: v=2.4 cv=VeFir1p9 c=1 sm=1 tr=0 ts=6b17a9ad cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=gHQF4maEOJ3orqVEorGlyw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=FXY6XUuPKTY5vrT8sg0A:9 a=QEXdDO2ut3YA:10 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-ORIG-GUID: 1N89pt2gLQ6FzWGyvyUgUsvtgB8uC98q
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAyNSBTYWx0ZWRfXxIjMg8lcpo/X
 YLm0tuO4LREvXVnTs+oQKHYRmLQZkGRy+p6foJsXFZuf3APlJPgT6Z3KQWWRuI1siVkJoGOI4hJ
 0Z2mF2ddQcGeL18gRUgDwmnqabFAkzxCRmW1fU51aol7sA40KhwyuQga5Qng1izYGPBrUkiaO83
 1kv1FA8Den8O3JpITu2TBNOEMu2ioYmpqGP76qRP6aWR8tLZSzmp4M4n3//zIs+7NB/03PIh3v+
 yXrLD6m+BrBWjpLJSPA3METDBOh7kbEksW0t+h9hasJq7Z16BE1EEA+xi2nVXCyypRgEXdOH3xX
 gmQasGEuAYcmWNAsuVId3uADH2IETETUZsvHt137suxazUAYkDDbgw2wmw9RPKFrAGMnElzlX0N
 sKmQ0UC+HrEpAv12wbPCt5uW//61Kn8ouEforwqkN0fsorETQ93DJxPxD0Vke6LcYMuexOhbu6B
 3tekBdGga+hpmENU9OQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAyNSBTYWx0ZWRfX9mzaWtMlGlIj
 qrOB9VuL2Dyo130VzMO4o5dxlZCuJuY6+iH1MZ8gMj0TyRzVjCArpqbbWyjk9iZ7FYqaOS4twR2
 nGNsKX3EOI99ZjpFaVGl6IlRUmGCcKg=
X-Proofpoint-GUID: 1N89pt2gLQ6FzWGyvyUgUsvtgB8uC98q
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 impostorscore=0 suspectscore=0 malwarescore=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080025
X-Mailman-Approved-At: Tue, 08 Dec 2026 12:50:15 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 3 Dec 2026 09:19:10 +0100, Neil Armstrong wrote:
> Before merging, could you test it on older non-MCQ platforms and older MCQ
> capable platforms ?

Tested v3 with CONFIG_UFS_MCQ=y on:

- Lemans (SA8775P, no MCQ), qcom-next with the series applied:
  SDB path. SPL loads U-Boot proper from UFS, and U-Boot boots Linux
  from UFS.
- SM8650 (MCQ capable), upstream main:
  - upstream DT, no "mcq" reg region: falls back to SDB.
  - "mcq" reg region added to the DT locally: MCQ path.
- Nord (MCQ capable), upstream main with the Nord v4 series:
  MCQ path, and SDB with CONFIG_UFS_MCQ disabled.

In each case: ufs init, scsi scan, scsi read, scsi write and boot to
Linux from UFS all work.

I'll add these results to the cover letter of v4.

Thanks,
Bhaskar
