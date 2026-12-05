Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F03C606A322
	for <u-boot@archiver.kernel.org>; Sat,  5 Dec 2026 15:58:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=xx27MKn/;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gY0sDgLO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EMvcIrDf
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7C3FD810AD;
	Sat,  5 Dec 2026 15:58:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id x4DDTE79TDb6; Sat,  5 Dec 2026 15:58:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 591FD81099
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796486291;
	b=ffLIXUFI2KyrkUapXF71/Pa/vXO/Irl2yasGOpXBX8Hzgt7UpNk8uPhHvVfqqlUcskid
	 fk6BHAayhQ5ZYJciKmDkt3XY5eJ+312Gio+Sdu7n6kM/6ePT/OSArmsFzd0tSl/8UWN2h
	 dEE3ymdtUmJXjXiv4b1wVhqCloz8pnKY9wDADIoyDTQ+TlBIBRnPHayaXCBGtGwDCg26G
	 KAk4uWGA2wx2U5xh0ELoHLhETE9cKe6/rwYcFu8QZ6gBrAzTceYbH6XnrIKPnFUs7atSa
	 F+s06ianeYqSFjbQrPmiFxfbjYq67h0bh3ZGz2YDlopRQKRZc1C+eh3kpTajVsX3TCQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796486291;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=mh04ujvZGGkOZ8Hhe+lv1VfPUSGlMCfEj2yPkH6jLiw=;
	b=aEz3B3vy0j1W4XbIoleUmdhnPlUBUN4+iFLH8oRR8f1KQF/6BxQw8zVdA6fIfpo4uyV1
	 aKypNP+0dFGWruRdHtoHxTc0ngM3cQMl7MNntUXa9j4puTcFxCRKazTfYepPySERqVZ3n
	 aZmAKSADYst4gOO6Vfah4Qtn/rU9lpCYzG3sb/EOgVtZYS7F6MZqVIogKcR6KXeODitPj
	 EgJla1F57v6trU0sYc1a+5r0r2hXdoOwYepstcbuJDViWDkg//wjirxruGifGxBCSusXN
	 3ZPPD2OwVkYrvxNZvTl/64sBg4rpG5n9+l+CavBxPHqKyvosBDK8OtlcJZqn+wmbgGQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gY0sDgLO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EMvcIrDf;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796486291;
	bh=mh04ujvZGGkOZ8Hhe+lv1VfPUSGlMCfEj2yPkH6jLiw=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=xx27MKn/RjmJPEDDSHc4rvA5HTvd7Z4yTZOpxNsICrn34lyiI5pcCtwtF/BemiID5
	 LJyZ+5yimyzCb2sY4L6OO1PoObnaCBgbVD6Zvaaykd0wUZR5C1Frq/W8r2roClm+dt
	 DdGRUQyoC3a+adw9nxnqCxLfTh6d7pljcjvTznbQ/zB8g83hWhqLS8kHO3kGHvT6dY
	 Xh3gh/C+8uqe6CZKi0bBOlQwtwmdDwiVwF/Ykx3wW+41uRKYGN0wPzjQjZDT3taBpO
	 QPos6fqDX2HBKo+u4GbexAHVkP+1GP1TivB6cVYGZZgy474m7ZW59U4HicJU4VVE9Y
	 AGPYY8m3cvv1Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 591FD81099;
	Sat,  5 Dec 2026 15:58:11 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id EF8C02FF
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 11:30:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id E0C0681295
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 11:30:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IOo77eUT8tyo for <u-boot@lists.u-boot-project.org>;
 Sat,  5 Dec 2026 11:30:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 391C98113E
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=205.220.180.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.180.131;
 helo=mx0b-0031df01.pphosted.com;
 envelope-from=balaji.selvanathan@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com
 header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1
 header.b=gY0sDgLO; dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=EMvcIrDf
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 391C98113E
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 11:30:52 +0000 (UTC)
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B596mOO879491
 for <u-boot@lists.u-boot-project.org>; Sat, 5 Dec 2026 11:30:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=mh04ujvZGGkOZ8Hhe+lv1V
 fPUSGlMCfEj2yPkH6jLiw=; b=gY0sDgLO10SgxvKoMS6kXN7tP9VoUcfhZc845c
 B4WEr1kQMYytRj4EVY6YB2dwA1OEbnpHaxBz1te0Pt71pGWmTTgfVXfD2x6GXSIk
 yAptRt7WnYLWqPNdvw9eSCyXXW03G7euRDhPpw0kk8/rIa88HuZCo3QnzM2zT2xM
 2xhepRGI03pGAvllCTByRgNj4tTuSydnUhX2nOzFD0hww4QhOyyOheKqzXRVFjv/
 rKKytY9ep0RBb0V2aQxdHGBx1Sc8qn6UW9ripkpcGVWOkdtDxq65A8VmdSwzw+39
 gP24XkqmktjhREatFsdMtW2iIDgGJqW8G7ORdPscc6DAcJLw==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbnj0ssy-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Sat, 05 Dec 2026 11:30:50 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id
 a92af1059eb24-1b5d6036854so5366292c88.1
 for <u-boot@lists.u-boot-project.org>; Sat, 05 Dec 2026 03:30:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796470250; x=1797075050;
 darn=lists.u-boot-project.org; 
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=mh04ujvZGGkOZ8Hhe+lv1VfPUSGlMCfEj2yPkH6jLiw=;
 b=EMvcIrDfC6NQyzx57kgnc8LpPiB+1QaPlkSE4Ndx9JyhyZyMZKGUiW7OCnU+stBloj
 hbvO5SvhgFC0QP8JG+HZE0zDuWYae8AZAS5t+1PqE4mJ3zWVmtRUqEgf7+I8zb99yWcY
 //3yqxNAnGWd1j3wnPm3Xyhqbm31otTMGmCS/h63oo+y7NCOfZ6ZIPAKDVzu/gL7Ld0i
 qWifKhpWXb2OJlSpLqmQnSFJ2vkpxbM6Q7J6idkwV5UF77B8SDSOJXgrfGM0GPVqG35L
 kEQPdyzEhiG4YwAKTIYkY8BSOL2UXPUF2psvR1B+LkABp4V/NjhPrO9wHsWNxgPCINAM
 H/xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796470250; x=1797075050;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=mh04ujvZGGkOZ8Hhe+lv1VfPUSGlMCfEj2yPkH6jLiw=;
 b=ubE3R53b5S8fa24AW4pHdLd+w/CNeXLelzfisbjdLwI+s1wlRFK15/sSbv74hTc8rF
 0lL7DBb48L3K9/GGloI6WrKiQX1Vx/pm07Z+XOLuydPP86MzC0V6jF35hx9VF+RldP46
 q1PEjJHoVul1gXAT3kBTroEy+cuBj4ay+E7F35MYuOH6AvapEAFMlU7czvMkZmvQQYOZ
 9bsRlZbiFKktk0giMbeMk2TFp8NcNSCD1fXbvtDfAE+XmUi9rDyMKiusTaukYcw0ivk4
 c007GKm+gjws3Ux0VQrxu+t2fHsFAwfLmAouaQmjttTy1GUzScgjCsX7kIuMjSTCuu3M
 J9FQ==
X-Gm-Message-State: APuU4Z8+lipUceGPOmsAnf18U117kXwfMcXOoAIMRWkOlmIxqWvINQhj
 yGHmjbYZeM1yCW4/yyaYu2hzPfoNUMpPnL7nmTIRyi3yUs3dN7YAcWvxCfmwDytE1y6mHSLU/GG
 z7w96Km2SRmL76FTgiTAZHFS/k/o4Wk4KqYyQRRpVWhVv0y/U5357hPLfuWhJcH7Doi8QInc=
X-Gm-Gg: AZFdTZew5s6qYrbzHtJXtersG07VRYrUH+11A7wTLaRLJS/IKs1Tu24XIuCtDGrmq+3
 lbN4oWQ7otwj6JzOfyKwIgi1KIBDonlCSCRRGT4KkTM/v8XiFFyT9jQfU0rmeFheu1tWPBHAYEx
 kqP3G5vgr1aMSFRv6+2wCAxtQAL+T2uD6tcS1FkVT95CDIA811hc1R8NhEieLHEz8XcuD8TAl0K
 RB+Op9xTnhTQNzVN+xgEq/QzqtGbM0UIG0NBw3SDJIsJklA4pPegzvnEbtPbK13tMQMDBMORzHD
 89bMFsurjsJSHMdgv075vzoO06XqVcdjOoG8q1a86V9dTz9Fy78I8Vi9o9Q2ee/kIKcZ+IMj5TE
 Pm7k6oEqORUmRpWbV90YGTtixWA6dVuuEF7/zCe7WYploDtd2qFiuYwycbzqUrYUmcYEzt84825
 08D4dEg7T9UlU0cQeKQgZyL2GR+09CWB5XpbiyaYWd/EDuYrxTBID6wFdPda9DC9v+FjClC2mFo
 dl6/g==
X-Received: by 2002:a05:701b:4282:10b0:1b2:6a01:f55e with SMTP id
 a92af1059eb24-1b5d712d32bmr4950298c88.34.1796470249617; 
 Sat, 05 Dec 2026 03:30:49 -0800 (PST)
X-Received: by 2002:a05:701b:4282:10b0:1b2:6a01:f55e with SMTP id
 a92af1059eb24-1b5d712d32bmr4950263c88.34.1796470248974; 
 Sat, 05 Dec 2026 03:30:48 -0800 (PST)
Received: from hu-bselvana-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5d6480265sm16224179c88.14.2026.12.05.03.30.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 03:30:48 -0800 (PST)
From: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
Subject: [PATCH v5 0/6] spl: ufs: add UFS boot support for Qualcomm
 Snapdragon in SPL
Date: Sat, 05 Dec 2026 17:00:34 +0530
Message-Id: <20261205-spl_ufs-v5-0-307188d68995@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIANr1E2sC/z3MTQ6DIBCG4auYWRcDCPRn1Xs0pkHESqJimUraG
 O5eyqKbSd7Jl2cHtMFZhEu1Q7DRofNLDnmowIx6eVji+tzAKVdUMUlwne7bgEQaboTtGn7UGvJ
 6DXZw7yLd2tyjw5cPnwJH8fsWg1F2/htREEoUEw3vacflyVw9Yv3c9GT8PNf5QJtS+gKv/o6Np
 QAAAA==
X-Change-ID: 20260615-spl_ufs-5c2c4eb327aa
To: u-boot@lists.u-boot-project.org, Simon Glass <sjg@chromium.org>,
 Sumit Garg <sumit.garg@kernel.org>, u-boot-qcom@groups.io
Cc: Tom Rini <trini@konsulko.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Bhupesh Sharma <bhupesh.linux@gmail.com>,
 Neha Malcom Francis <n-francis@ti.com>, Johan Jonker <jbx6244@gmail.com>,
 Casey Connolly <casey.connolly@linaro.org>,
 Carlo Caione <ccaione@baylibre.com>, Anshul Dalal <anshuld@ti.com>,
 Petr Hodina <petr.hodina@protonmail.com>,
 Michael Srba <Michael.Srba@seznam.cz>, Jonas Karlman <jonas@kwiboo.se>,
 Quentin Schulz <u-boot@0leil.net>, Kever Yang <kever.yang@rock-chips.com>,
 Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>,
 David Lechner <dlechner@baylibre.com>,
 Heinrich Schuchardt <xypron.glpk@gmx.de>,
 Alexey Charkov <alchark@flipper.net>, Peng Fan <peng.fan@nxp.com>,
 Daniel Golle <daniel@makrotopia.org>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Martin Herren <sputnik@on-the-web.ch>,
 Julien Masson <jmasson@baylibre.com>,
 =?utf-8?q?J=C3=B6rg_Sommer?= <joerg@jo-so.de>,
 Jorge Ramirez-Ortiz <jorge.ramirez@oss.qualcomm.com>,
 Bastien Curutchet <bastien.curutchet@bootlin.com>,
 Denis Mukhin <dmukhin@ford.com>,
 Mattijs Korpershoek <mkorpershoek@kernel.org>,
 Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>,
 Sumit Garg <sumit.garg@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796470239; l=4283;
 i=balaji.selvanathan@oss.qualcomm.com; s=20260213; h=from:subject:message-id; 
 bh=FTrb0f7z8WTwjYFtHppTu94rxRsFe87aiJCguxqUquw=;
 b=EBGD/+7AYdVQndo+HXqFQMr2FeNcc6hKTkafT2LEXN4gAz/j1rN3R+4GXUcTre2p3W6QFElJz
 fD34CaNhEKFAzhFRTFQ7MMJBJ2iSYXZl77aQfAQGDX7BbRziMk3iZpP
X-Developer-Key: i=balaji.selvanathan@oss.qualcomm.com; a=ed25519;
 pk=CDpYiUU3SH7KGEtsBvY2tBGPiWfMxqWJF0p2LftOfnc=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDA0NSBTYWx0ZWRfX3WcOYyzOqAMM
 4LSrVezfLlgVH9buuqM02bEBiHtipuxe98+O45l3GJ9jOVmDlvVMRNf4hR7rgIYNTUa6r8wZMJ1
 ZufDu/ECR5VuCPJimtxm64GJqWTthMA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDA0NSBTYWx0ZWRfX1IvuqXAiElgH
 Tj9VqtX+fGL1EJ0MYKq3zci0MXy9G2qhn4oYRgg5BHbWf5clsEiyJ6jko8kUwAJS7aOsbAhHQbt
 Jw8UP+eVwSu80T9M8IDK7zYr9PQ+YqlF9U8rC4UgwdU7seQSrSgWPCJywPkASee+HRQOZGlLqUb
 A9E+J+2HcSSbnIAcnDadvFw1b/fOvsiy04CuvZcsh8UrSLeKTLYnn6Qmzg38j5rH63xfYiqhZpD
 zyvu/scn/cKan/c8YNBOZX23lP2kKDOsICOtwZd+yq1TNZCq+seZTc54ybQNQNQ/iHu7i+D78bZ
 n8wy8WBtDmaL/BwidUULgg/5W1zc9safk/pp5GWJ3MFK/ZzJDqGOES35glNneteeMrSdbh6Mo8X
 2/xBMi/B8FRp4hLwgxdxmFrVkTxtTRxVsObkUqx5RaLC3mV44aG0cqJr7amM+jWqgTVGPeWnuAU
 IpVF4MJZ1n5aBPgdqow==
X-Proofpoint-ORIG-GUID: fw2DX4TEAKBR7wh7EDX44z7H59NfI8eo
X-Authority-Analysis: v=2.4 cv=LJbz05W9 c=1 sm=1 tr=0 ts=6b13f5ea cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=53AwDKusT8_4U_Yk4ZYA:9 a=QEXdDO2ut3YA:10
 a=Kq8ClHjjuc5pcCNDwlU0:22
X-Proofpoint-GUID: fw2DX4TEAKBR7wh7EDX44z7H59NfI8eo
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 phishscore=0 spamscore=0 suspectscore=0
 impostorscore=0 bulkscore=0 clxscore=1015 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612050045
X-Mailman-Approved-At: Sat, 05 Dec 2026 15:58:09 +0000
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Lemans EVK, XBL hands over to U-Boot SPL, which loads the
TFA-OPTEE-U-Boot FIT image from a UFS partition. SPL_UFS_SUPPORT
currently only works on the RK3576 boards, which load U-Boot from a
fixed sector.

This series renames SPL_UFS_SUPPORT to SPL_UFS, so the Makefiles can
use CONFIG_$(PHASE_)UFS, and updates the RK3576 defconfigs and
rk3576-u-boot.dtsi to match. It then builds the UFS/SCSI core in SPL
whenever SPL_UFS is set, adds the Qualcomm UFS host controller and QMP
PHY drivers for SPL, and lets the SPL UFS loader find U-Boot by
partition name or number.

This series does not depend on my other series. It is build tested on
rock-4d-rk3576 and nanopi-m5-rk3576, the two existing SPL_UFS users.

Signed-off-by: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
---
Changes in v5:
- Rebase on latest main
- Squash the three SPL_UFS_SUPPORT rename patches into one and rename
  the symbol in rk3576-u-boot.dtsi
- Select SPL_PARTITION_GET_INFO from
  SYS_MMCSD_RAW_MODE_U_BOOT_USE_PARTITION_DYNAMIC
- Drop the "spl: add UFS boot mode defines to spl.h" patch and the
  spl_ufs_boot_mode() hook; SPL UFS always loads in raw mode
- Fix the UFS partition number fallback, which was skipped unless
  SPL_UFS_RAW_U_BOOT_PARTITION_NUM was 1
- Link to v4: https://lore.kernel.org/r/20261019-spl_ufs-v4-0-61432d0b258c@oss.qualcomm.com

Changes in v4:
- Drop the five non-UFS patches (GENI, pinctrl, serial,
  PMIC/SPMI) to be sent separately
- Rewrite the cover letter
- Build scsi/ and ufs/ with CONFIG_$(PHASE_)UFS and drop the
  unconditional "obj-y += ufs/"
- Add a SPL_PARTITION_GET_INFO symbol, selected by its users, instead
  of extending the defined() chain in part.h
- Move the Makefile/Kconfig patches ahead of the loader changes
- Link to v3: https://lore.kernel.org/u-boot/20260615-spl_ufs-v3-0-360bceb29596@oss.qualcomm.com/

Changes in v3:
- Simplified partition selection logic in ufs_load_image_raw_partition
- Removed spl: ufs: add SPL_UFS_FS Kconfig and filesystem boot stub
- Link to v2: https://lore.kernel.org/u-boot/20260606-spl_ufs-v2-0-72fed24ef01b@oss.qualcomm.com/

Changes in v2:
- Renamed SPL_UFS_SUPPORT to SPL_UFS for naming consistency.
- Added SPL_UFS_RAW_U_BOOT_USE_SECTOR config to clearly choose between
  sector or partition
- Refactored the codes in common/spl/spl_ufs.c to use helper functions
  to make the codes readable and clear
- Add the filesystem support in SPL UFS as a seperate patch
- Correct SPL_UFS_SUPPORT config name in lib/Makefile
- Added SPL_QCOM_GENI Kconfig and $(PHASE_) support for GENI
- Added SPL_PINCTRL_QCOM_* symbols and $(PHASE_) Makefile
- Added SPL_MSM_SERIAL and SPL_MSM_GENI_SERIAL Kconfig
- Updated Qualcomm PMIC and SPMI Makefiles to use $(PHASE_)
- Link to v1: https://lore.kernel.org/u-boot/20260409-spl_ufs_only-v1-0-f7e0e243d805@oss.qualcomm.com/

---
Balaji Selvanathan (6):
      spl: ufs: rename SPL_UFS_SUPPORT to SPL_UFS
      ufs: qcom: add SPL_UFS_QCOM Kconfig and SPL build support
      phy: qcom: add SPL_PHY_QCOM_QMP_UFS for SPL UFS boot
      spl: ufs: add Kconfig choice for U-Boot location method
      part: introduce SPL_PARTITION_GET_INFO and select it from consumers
      spl: ufs: add partition-based U-Boot loading support

 arch/arm/dts/rk3576-u-boot.dtsi    |   2 +-
 common/spl/Kconfig                 |  58 +++++++++++++++++--
 common/spl/Makefile                |   2 +-
 common/spl/spl_ufs.c               | 115 +++++++++++++++++++++++++++++++------
 configs/nanopi-m5-rk3576_defconfig |   2 +-
 configs/rock-4d-rk3576_defconfig   |   2 +-
 disk/Kconfig                       |   8 +++
 drivers/Makefile                   |   3 +-
 drivers/phy/qcom/Kconfig           |   7 +++
 drivers/phy/qcom/Makefile          |   2 +-
 drivers/scsi/Makefile              |   2 +-
 drivers/ufs/Kconfig                |  12 +++-
 drivers/ufs/Makefile               |   4 +-
 include/part.h                     |   4 +-
 lib/Makefile                       |   2 +-
 15 files changed, 185 insertions(+), 40 deletions(-)
---
base-commit: 3257d2b37be49c8570b31c0f56adfef15671f76b
change-id: 20260615-spl_ufs-5c2c4eb327aa

Best regards,
-- 
Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>

