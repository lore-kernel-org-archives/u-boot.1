Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5BB1606A322
	for <u-boot@archiver.kernel.org>; Sat,  5 Dec 2026 15:58:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=pYT1Rkyx;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YAryeF85;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fnjziyaS
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3EBCC60660;
	Sat,  5 Dec 2026 15:58:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9Uzku-AGQaSI; Sat,  5 Dec 2026 15:58:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 0725E6064A
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796486293;
	b=s8GRZmnk8o/vUcKop2ixerQRvsGTtOicyvwXZCNao4jfTYzaff4Tv3rGRLtmNT+fPJj0
	 jalrj5CkAxY9Gl8bcLj3N5WXQ0KS4B275mINz4aoGjL9efrgmdaw2XOCUBhpcoJOO6Qn3
	 qy6HVGnL45Lo3ldN94V7F1tncmw9C2QfXKzrSeYvJIgNA/i41TxWSl2CzQ/NiE6iyPGvI
	 mjGd8tDpB0ckC3r/Or3nEXAOmiOVmZtFCtby4CB+rbK5QPdPfw28bCu92WHFbKtYRs5zq
	 1cgO6gNDn5eIW/AR2GSN4vRJ9Ycg1B4J3AsGYHTHK/sO3hdcRuUXJwEMCisMbPy86Tw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796486293;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=DULX4eun0kcdQXFFEYXQpOSo4WDH8Cg7PkuTD6+pn+4=;
	b=YaMSIvHKuzAWQuexZDHYC+r+fJyqc7GDp9GZO/77bbv8NGkMlOCj7Q6Wujaxks7+YMEJ
	 5fLwr9V13UqXVtkX5sOMEIKHc8K1GumpfDNPHtK0V55Rrn1YK9u8y61QtxacxkWAQVRd2
	 oVLeyWL3h3Eaoo1XfGiaOAp8vIk5t+noyWqTvZw7Mdqj3bzcMUb+lFIWCUW914K/XoYy2
	 jJjbAFnMtycR9cIZs/cd/9gpINQPoU+VYT/uF+uldILOkLv3yzqNdbcawOUXVq6PysJie
	 hpzIrousA9jS0BE5JfQRiu46StZGKkEYxBJxZJOu1JuZQY/GP4HI36WNR7ny80v/hdw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796486293;
	bh=DULX4eun0kcdQXFFEYXQpOSo4WDH8Cg7PkuTD6+pn+4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=pYT1RkyxwvilanuV/eGDc4YXPgzEdU94IU1Sdmj/xoQhjnXa6EqLnBbG0W6aYPT4M
	 yfqtc1vqBBblx23M2Ir1KGYbg9irw51JZaQ6SbR/S5ffVpGFcWjJM1R/DT3RrCoXgq
	 jDIjyv4yqXSDQXM14Petpe3xKEKpoaUef3uiKK4LTFkisv0tdSwc0xjFyEghZpx8nx
	 jbNNRkhgNlnqSvhr6YDu4Qe9eEc8d0AK1i6HfkQNjzRB67vPogif7HY5TcqAAZPPpx
	 fUVDlfqsB35TPcMPhaDA2DkHPvJ8sow5gIx7S3OULkJLRKxc1Uh8K3zUXof8fKc1+O
	 wyr3qYzoG8ZBA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0725E6064A;
	Sat,  5 Dec 2026 15:58:13 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 03217E0
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 11:31:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id DE12440A08
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 11:31:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TZDbT15vxYp5 for <u-boot@lists.u-boot-project.org>;
 Sat,  5 Dec 2026 11:31:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 143A6409F7
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=205.220.180.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.180.131;
 helo=mx0b-0031df01.pphosted.com;
 envelope-from=balaji.selvanathan@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com
 header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1
 header.b=YAryeF85; dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=fnjziyaS
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 143A6409F7
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 11:31:01 +0000 (UTC)
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B596VNs3590526
 for <u-boot@lists.u-boot-project.org>; Sat, 5 Dec 2026 11:31:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 DULX4eun0kcdQXFFEYXQpOSo4WDH8Cg7PkuTD6+pn+4=; b=YAryeF85zMpSiJxG
 29rTEtiuWhPxxzFUSJR09KZ1bvpkR2kFkCNh345dHefoe4wD68KyEXRkd0qMsSAd
 zO58JvrN436eaKf5W78C6pCTwxLUbhpAuLIOjEGvfsAsU+WBbxLi+QnWEuIocPmp
 OD5eGFAy0hZJuUvvZI0qGPmjpqyGGmw6yK+b30YT7twKrl5i7qAFz6WEzFhvo/A2
 Kvy3PQU3HBDG7YeoOA2LagIXAJRUwv9q01rYcB1DP8Q2CbbCTMX7Yz1rJnB111rt
 QWx02RMMFg2+hnQO1+CtqLkPZP8m1zOPW1YHwYGhhmuexGS2Ge0hozSpJv0FamZu
 ciWM3A==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbnvrry5-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Sat, 05 Dec 2026 11:31:00 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id
 a92af1059eb24-1b5d5fad69bso2605052c88.1
 for <u-boot@lists.u-boot-project.org>; Sat, 05 Dec 2026 03:31:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796470259; x=1797075059;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=DULX4eun0kcdQXFFEYXQpOSo4WDH8Cg7PkuTD6+pn+4=;
 b=fnjziyaSBFqKgk6kXyqsg+rucG1Mw2/ENRs9zePzjvt2lhf9HpLOkI8juigaluy7RE
 is0qJcTnAHB0kxfYLe+/3ZtLF1hBJFF5t5ePtczKGdaB0qiOjAQmbwEHDBUYbu8ToG7y
 Ftos8kw11rTHNj6/cLBBmLYjr9yIYO86m8h/wNmr+Upo+gRhvGtanhsSiWYpxbkS6vPK
 RS2+yH0tFKwMAKUJjouNBFhm3llRSvzKn1J4cJvprgwnYOkrgGcDlL5Z2UemmnkdpCuJ
 t/JQG3l8WXkc85WNvvKfmlWydVzKjG0MgvNU/APEZwtARsSWuaphyFlr39dQMImcpHgF
 sdLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796470259; x=1797075059;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=DULX4eun0kcdQXFFEYXQpOSo4WDH8Cg7PkuTD6+pn+4=;
 b=Yl7FoeUp+juj7hpfwSj62SqDJXt3YwcdL4Jv2M8qMP5COTj7QCf7Esegu6E2RYbIAf
 EaSuwg5wf7hb7UddjXYorpmgD2EWhR0q1AJBvkScAlvNIft1cd0AY/tnpOkJ2C1pwo+G
 xoxrquIBdk5ahBVEmUgZaWcq2h8HuQktE3W0N7xTY/xWzFgwqa5RCXzvqzdBzzw60ukU
 UAeUrwljeLaxk9drCAbN8WCUaaNMHfBB2b2ru9yGfOjQO28x4zqBKUmQ3kWK3F6oS7Td
 Fgjpv+Tqp1xeijC/Uh2s3QZL+BhHQhl1VeUJY37NKa+FwvgU9uTFBxPm17uVOv5a+JJq
 XbeQ==
X-Gm-Message-State: APuU4Z8/8vY1QbkwI7gtT3gj0PCC4tZycKfPOdZh35OKACkoioDql2g4
 xW4IqiFhj4iQxWg86KoQpm7/VTCoe9DLOq0YI0uUPUg0LSB5A0o02LpebpM0nhlMfebvE54mziJ
 i33ZnAeu8ufrTEMrcsfCGqmuJ3IjCr6Hzc7HOgnvpxg8qawD8A1MnYumpocE7nWU7tSC3Elo=
X-Gm-Gg: AZFdTZeCnxHED3fQ5aCl60rZlwvzNO1ixD8cpXReIdwPIqojmDfpCOwmj+WF9BuzAOB
 l/OJrkgof1IdlNwSuwEx7lmotu6ZBIJemyzmPKJ7G/d6ulswA/wJhhrZIozaT8/ipMBc4Z9vJzP
 XIo49p90XpvZOEni6VvsFxuNdch5U/jmgqvfGC1yHVir42F+aK2f4IoVJHUowp5iUexS8AVu6H8
 Hn+aVsxYxK18pGIbV/Jo8K2qUKdz+3gxOYOm8iCTv8wdhmon8z3HyeuKd0Rjrf4FnI7kbHUGWiV
 wmxK4N0tb2pNrcFQUhNPlvrLcZY7vKznCVoQL30/s7WGzpNAtCQlbXD9jnZ3/bdyif3LdD9GzXm
 28tHSY5mrLeGSEbQbSbP6XyBPwROD14dj3WP/0nOP8cAq6I7yjUCgUBSGpBbGaf+zrtMWgWpdPm
 zm+5k1BkKWLku4DTR9xW/W+9ZLfiX+KUTxMrFTVWjn3Ead2PC5vEuQkx7PeTSrqHfch69Q+0wnd
 2vRkg==
X-Received: by 2002:a05:701a:cc82:20b0:151:6e80:baa9 with SMTP id
 a92af1059eb24-1b5d70c4fc1mr4128716c88.12.1796470259112; 
 Sat, 05 Dec 2026 03:30:59 -0800 (PST)
X-Received: by 2002:a05:701a:cc82:20b0:151:6e80:baa9 with SMTP id
 a92af1059eb24-1b5d70c4fc1mr4128681c88.12.1796470258597; 
 Sat, 05 Dec 2026 03:30:58 -0800 (PST)
Received: from hu-bselvana-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5d6480265sm16224179c88.14.2026.12.05.03.30.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 03:30:58 -0800 (PST)
From: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
Date: Sat, 05 Dec 2026 17:00:35 +0530
Subject: [PATCH v5 1/6] spl: ufs: rename SPL_UFS_SUPPORT to SPL_UFS
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261205-spl_ufs-v5-1-307188d68995@oss.qualcomm.com>
References: <20261205-spl_ufs-v5-0-307188d68995@oss.qualcomm.com>
In-Reply-To: <20261205-spl_ufs-v5-0-307188d68995@oss.qualcomm.com>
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
 Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796470239; l=7612;
 i=balaji.selvanathan@oss.qualcomm.com; s=20260213; h=from:subject:message-id; 
 bh=MK5MjwkHyPbkKx0QJMODlziZ6BhO4vjXeEP3YvBGFo8=;
 b=IZoTmxRxDInsYS/WZGEsA85kJQNgeh/V/nR2CGRBQHic07O56FPyQQ3bBRdr02oDzxZSnAvIt
 a+4wNacUuXXC4YC9CF0PLNx9aanLiP561hjmidUjPVXIXcBk6PnU6i1
X-Developer-Key: i=balaji.selvanathan@oss.qualcomm.com; a=ed25519;
 pk=CDpYiUU3SH7KGEtsBvY2tBGPiWfMxqWJF0p2LftOfnc=
X-Proofpoint-GUID: XOJQ8mm6wqTzhsWbBbf6J4EshYwNUjXT
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDA0NSBTYWx0ZWRfXyP7SDVnwkI6A
 K4DiOhJ1F87VxLnzz70NMgA2ayMjb43A4HVcrMOcObXH7MZd4b1R5E9EeKXOCAeDE5ZsVuBMl4L
 Q/PoGNAuSzIs3y62YDNtcVcTkI1ddCHXe4WqB2+dgFXAxYdfuNPGpOo0lY5os5EG2UrdYS0mN+0
 5EGJy+vgVjOH0YECwRyjuIw8SC75S9maCPIjrfkyPXmMHBdYyWM7WcOW4PfEkbI+E83R5MIk/k7
 42q4e3oJCGNm+lHOOHoFMv+rDHH2gV8GOjoGPJeWWXF/+Pz9Zz1YIY/s7+V9V6EOvYUTutBoKzF
 atN7cdkTy54xo76YFkFrdQtVtxeFCi6pNx5HGtLt/51FfZOPVNY8IzyS/4IHyYZwDYT622yFTos
 h+J2Ssg64PQdzgYQkIwRrUSXUB6+Pt22TjFXxZJAigHecajU6Jn3Q3FH4Wk9FRq0AUIxzaV9uxg
 W6hTJ2qwpwKWiEwre+g==
X-Authority-Analysis: v=2.4 cv=N5e8hG9B c=1 sm=1 tr=0 ts=6b13f5f4 cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=sozttTNsAAAA:8 a=EUspDBNiAAAA:8 a=71MCIaTRmTOi7WA1sJEA:9 a=QEXdDO2ut3YA:10
 a=Kq8ClHjjuc5pcCNDwlU0:22
X-Proofpoint-ORIG-GUID: XOJQ8mm6wqTzhsWbBbf6J4EshYwNUjXT
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDA0NSBTYWx0ZWRfX8r9+lU5rXktX
 rKyq1D4fWR5eH5ue5WpJmnyZqeJDQS/leGZpLRV8DXY4Ui1tt+Jdjy9ScDd90HWUywgBuxeQ29I
 ryGyXhCTXpUMrc4sVQMp1ff+SZJFCbs=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 spamscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612050045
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Rename the Kconfig symbol SPL_UFS_SUPPORT to SPL_UFS to match the
other SPL storage options (SPL_SATA, SPL_MMC). The shorter name works
with the $(PHASE_) prefix macro, so the Makefiles can use
CONFIG_$(PHASE_)UFS for both SPL and U-Boot proper.

Build scsi/ and ufs/ with CONFIG_$(PHASE_)UFS in drivers/Makefile and
drop the unconditional "obj-y += ufs/". Switch the ufs-uclass.o and
charset.o rules to the $(PHASE_) form.

Update the rk3576-u-boot.dtsi guard and the nanopi-m5-rk3576 and
rock-4d-rk3576 defconfigs to match the renaming.

Signed-off-by: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
---
Changes in v5:
- Squash the lib/Makefile and defconfig rename patches into this one
  so every step builds and the RK3576 defconfigs keep SPL UFS enabled
- Rename CONFIG_SPL_UFS_SUPPORT in arch/arm/dts/rk3576-u-boot.dtsi
- Drop Tom Rini's Reviewed-by from the lib/Makefile patch, since this
  patch now covers the whole rename

Changes in v4:
- Use CONFIG_$(PHASE_)UFS for both scsi/ and ufs/ in drivers/Makefile
  and drop the unconditional "obj-y += ufs/"
- Switch drivers/ufs/Makefile's ufs-uclass.o rule to the $(PHASE_)
  prefix macro

Changes in v3:
- Updated commit description to clarify on why SPL_UFS does not
  need to depend on CONFIG_UFS

Changes in v2:
- newly added in v2
---
 arch/arm/dts/rk3576-u-boot.dtsi    | 2 +-
 common/spl/Kconfig                 | 7 +++----
 common/spl/Makefile                | 2 +-
 configs/nanopi-m5-rk3576_defconfig | 2 +-
 configs/rock-4d-rk3576_defconfig   | 2 +-
 drivers/Makefile                   | 3 +--
 drivers/scsi/Makefile              | 2 +-
 drivers/ufs/Kconfig                | 4 ++--
 drivers/ufs/Makefile               | 2 +-
 lib/Makefile                       | 2 +-
 10 files changed, 13 insertions(+), 15 deletions(-)

diff --git a/arch/arm/dts/rk3576-u-boot.dtsi b/arch/arm/dts/rk3576-u-boot.dtsi
index 8db9495c6d4..a075f1e2cd2 100644
--- a/arch/arm/dts/rk3576-u-boot.dtsi
+++ b/arch/arm/dts/rk3576-u-boot.dtsi
@@ -81,7 +81,7 @@
 	bootph-some-ram;
 };
 
-#ifdef CONFIG_SPL_UFS_SUPPORT
+#ifdef CONFIG_SPL_UFS
 &gpio4 {
 	/* This is specifically for GPIO4_D0, which is the only 1.2V capable
 	 * pin on RK3576 available for use as the UFS device reset, thus
diff --git a/common/spl/Kconfig b/common/spl/Kconfig
index 4930ecb0861..c837f831212 100644
--- a/common/spl/Kconfig
+++ b/common/spl/Kconfig
@@ -1639,9 +1639,8 @@ config SPL_THERMAL
 	  automatic power-off when the temperature gets too high or low. Other
 	  devices may be discrete but connected on a suitable bus.
 
-config SPL_UFS_SUPPORT
+config SPL_UFS
 	bool "Support loading from UFS"
-	depends on UFS
 	select SPL_LOAD_BLOCK
 	help
 	  Enable support for UFS in SPL. This allows
@@ -1650,7 +1649,7 @@ config SPL_UFS_SUPPORT
 
 config SPL_UFS_RAW_U_BOOT_DEVNUM
 	int "SCSI device number of the UFS device to load U-Boot from"
-	depends on SPL_UFS_SUPPORT
+	depends on SPL_UFS
 	default 0
 	help
 	  UFS devices are usually configured with multiple LUNs, which present
@@ -1663,7 +1662,7 @@ config SPL_UFS_RAW_U_BOOT_DEVNUM
 
 config SPL_UFS_RAW_U_BOOT_SECTOR
 	hex "Address on the UFS to load U-Boot from"
-	depends on SPL_UFS_SUPPORT
+	depends on SPL_UFS
 	default 0x800 if ARCH_ROCKCHIP
 	help
 	  Address on the block device to load U-Boot from.
diff --git a/common/spl/Makefile b/common/spl/Makefile
index 9c94e8f143e..9714ada59f4 100644
--- a/common/spl/Makefile
+++ b/common/spl/Makefile
@@ -38,7 +38,7 @@ obj-$(CONFIG_$(PHASE_)DFU) += spl_dfu.o
 obj-$(CONFIG_$(PHASE_)SPI_LOAD) += spl_spi.o
 obj-$(CONFIG_$(PHASE_)RAM_SUPPORT) += spl_ram.o
 obj-$(CONFIG_$(PHASE_)USB_SDP_SUPPORT) += spl_sdp.o
-obj-$(CONFIG_$(PHASE_)UFS_SUPPORT) += spl_ufs.o
+obj-$(CONFIG_$(PHASE_)UFS) += spl_ufs.o
 endif
 
 obj-$(CONFIG_$(PHASE_)UPL) += spl_upl.o
diff --git a/configs/nanopi-m5-rk3576_defconfig b/configs/nanopi-m5-rk3576_defconfig
index 88b6d0f9e86..edb71b87a7b 100644
--- a/configs/nanopi-m5-rk3576_defconfig
+++ b/configs/nanopi-m5-rk3576_defconfig
@@ -23,7 +23,7 @@ CONFIG_SPL_MAX_SIZE=0x40000
 CONFIG_SPL_DM_RESET=y
 CONFIG_SPL_SPI_LOAD=y
 CONFIG_SYS_SPI_U_BOOT_OFFS=0x60000
-CONFIG_SPL_UFS_SUPPORT=y
+CONFIG_SPL_UFS=y
 CONFIG_CMD_MEMINFO=y
 CONFIG_CMD_MEMINFO_MAP=y
 CONFIG_CMD_ADC=y
diff --git a/configs/rock-4d-rk3576_defconfig b/configs/rock-4d-rk3576_defconfig
index 93faf09962c..96527c3faa0 100644
--- a/configs/rock-4d-rk3576_defconfig
+++ b/configs/rock-4d-rk3576_defconfig
@@ -23,7 +23,7 @@ CONFIG_SPL_MAX_SIZE=0x40000
 CONFIG_SPL_DM_RESET=y
 CONFIG_SPL_SPI_LOAD=y
 CONFIG_SYS_SPI_U_BOOT_OFFS=0x60000
-CONFIG_SPL_UFS_SUPPORT=y
+CONFIG_SPL_UFS=y
 CONFIG_CMD_MEMINFO=y
 CONFIG_CMD_MEMINFO_MAP=y
 CONFIG_CMD_ADC=y
diff --git a/drivers/Makefile b/drivers/Makefile
index ff6853b06a2..5fc72932652 100644
--- a/drivers/Makefile
+++ b/drivers/Makefile
@@ -39,6 +39,7 @@ obj-$(CONFIG_$(PHASE_)SERIAL) += serial/
 obj-$(CONFIG_$(PHASE_)SPI) += spi/
 obj-$(CONFIG_$(PHASE_)SPMI) += spmi/
 obj-$(CONFIG_$(PHASE_)TIMER) += timer/
+obj-$(CONFIG_$(PHASE_)UFS) += scsi/ ufs/
 obj-$(CONFIG_$(PHASE_)VIRTIO) += virtio/
 obj-$(CONFIG_$(PHASE_)DM_MAILBOX) += mailbox/
 obj-$(CONFIG_$(PHASE_)REMOTEPROC) += remoteproc/
@@ -77,7 +78,6 @@ obj-$(CONFIG_SPL_USB_HOST) += usb/host/
 obj-$(CONFIG_SPL_SATA) += ata/ scsi/
 obj-$(CONFIG_SPL_LEGACY_BLOCK) += block/
 obj-$(CONFIG_SPL_THERMAL) += thermal/
-obj-$(CONFIG_SPL_UFS_SUPPORT) += scsi/ ufs/
 
 endif
 endif
@@ -125,7 +125,6 @@ obj-y += thermal/
 obj-$(CONFIG_TEE) += tee/
 obj-$(CONFIG_ARM_FFA_TRANSPORT) += firmware/arm-ffa/
 obj-y += axi/
-obj-y += ufs/
 obj-$(CONFIG_W1) += w1/
 obj-$(CONFIG_W1_EEPROM) += w1-eeprom/
 
diff --git a/drivers/scsi/Makefile b/drivers/scsi/Makefile
index c9af60d5d03..6d1f57bf101 100644
--- a/drivers/scsi/Makefile
+++ b/drivers/scsi/Makefile
@@ -16,7 +16,7 @@ ifdef CONFIG_XPL_BUILD
 ifdef CONFIG_SPL_SATA
 obj-$(CONFIG_SCSI) += scsi.o scsi-uclass.o
 endif
-ifdef CONFIG_SPL_UFS_SUPPORT
+ifdef CONFIG_SPL_UFS
 obj-$(CONFIG_SCSI) += scsi.o scsi-uclass.o
 endif
 endif
diff --git a/drivers/ufs/Kconfig b/drivers/ufs/Kconfig
index f174ca0841d..2616d3804f0 100644
--- a/drivers/ufs/Kconfig
+++ b/drivers/ufs/Kconfig
@@ -78,8 +78,8 @@ config UFS_ROCKCHIP
 	depends on UFS
 	depends on DM_GPIO
 	depends on RESET_ROCKCHIP
-	depends on SPL_DM_GPIO || !SPL_UFS_SUPPORT
-	depends on SPL_RESET_ROCKCHIP || !SPL_UFS_SUPPORT
+	depends on SPL_DM_GPIO || !SPL_UFS
+	depends on SPL_RESET_ROCKCHIP || !SPL_UFS
 	help
 	  This selects the Rockchip specific additions to UFSHCD platform driver.
 
diff --git a/drivers/ufs/Makefile b/drivers/ufs/Makefile
index d60440ca119..c2744e32b96 100644
--- a/drivers/ufs/Makefile
+++ b/drivers/ufs/Makefile
@@ -3,7 +3,7 @@
 # Copyright (C) 2019 Texas Instruments Incorporated - https://www.ti.com
 #
 
-obj-$(CONFIG_UFS) += ufs-uclass.o
+obj-$(CONFIG_$(PHASE_)UFS) += ufs-uclass.o
 obj-$(CONFIG_UFS_AMD_VERSAL2) += ufs-amd-versal2.o ufshcd-dwc.o
 obj-$(CONFIG_UFS_CADENCE) += cdns-platform.o
 obj-$(CONFIG_UFS_MEDIATEK) += ufs-mediatek.o
diff --git a/lib/Makefile b/lib/Makefile
index 925cb619807..6d1825028bd 100644
--- a/lib/Makefile
+++ b/lib/Makefile
@@ -151,7 +151,7 @@ else
 obj-$(CONFIG_$(PHASE_)SPRINTF) += vsprintf.o
 endif
 obj-$(CONFIG_$(PHASE_)STRTO) += strto.o
-obj-$(CONFIG_$(PHASE_)UFS_SUPPORT) += charset.o
+obj-$(CONFIG_$(PHASE_)UFS) += charset.o
 else
 # Main U-Boot always uses the full printf support
 obj-y += vsprintf.o strto.o

-- 
2.34.1

