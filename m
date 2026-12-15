Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41D3E606A31F
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 13:19:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=GTEnnTwJ;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Dlz1NzRD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jWUiycNS
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 59AE180F81;
	Tue, 15 Dec 2026 13:19:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pXEBkYbM1_EV; Tue, 15 Dec 2026 13:19:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 850A680F76
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797340760;
	b=HiztArJwBqHbYDTwM2nIsKqT7bl9GIogUzhwnqo5bnJq2QvGNXL3W/za2bZXFCVUJD1D
	 3Wkj4lNTuh8WNR8XAignnqH5gA2JJN/P0WjqQEu7DOz2JItyWIZNXzvoQuIs1jLnAko+3
	 6zr/JcphofhMgQioqo2+r6RU2YX/3erHJiymRuUaJnoBymqyD3joiCnW2txXL4gQ7dA11
	 eo33qEkLg8gpkfv/ZdStZs9qFZqDmFrOkoaZdwvroXkO7IQBtqVKXGop4LgHRJt/LkbVP
	 vEPyfjg8TXmVVzZB2vd0NuTo+5DpUyVM2JNyPIGo+iAOChSHdPA754t49rsVJizzyTw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797340760;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=g8qumFwbFIJZseZi8wGiMf9pCcgXBHr9UZY/B3S2pck=;
	b=EOIFXMF3oLkmgaATkeIZkxzFu4YaUUFo0vWF/VImMF2zyU3VPRJTDtUoIJqBdLkJhldq
	 JeoS/Uehnbh0RDPLtLMn+mqgzHt/LLTJ7l4RtqrU1HPpuUqhdij5QQAvrYiT0oSiHkMWh
	 NkahABUy/AicmQobLqBEOXlvcj5PChwJy/pb2AwsbDX4jesV9ajkO8Yti812/M4YvdgCn
	 mt3eg0QZR1E6aH6GVW1Z5MSpBaa9nANyZ/EAnWYGh3beKtHOLnpSATe9ZnL+CtNKjLyCP
	 iudVWf8FWhfJQCIehOu53v7eNqEfwA+fleNvHTlFFpe0PX+n3lZOITy8rdPPNY3+pQQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Dlz1NzRD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jWUiycNS;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797340760;
	bh=g8qumFwbFIJZseZi8wGiMf9pCcgXBHr9UZY/B3S2pck=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=GTEnnTwJBwcbH+92cdvXgWcuX2AVtjFNk3XRDyzv14EjmC9st5mdBRMFtiIVx7oJI
	 O58qcpYp7KhRv/+3fzMACDYeSO5qx2FfEMM4LKAZfQt2FBDUXVRvT/KvECjjrURgvr
	 eJM40ZSU+v4SzqlrBiPLtbi5Sas6XlEU/cduve/ddAJeMiu6+8sfZ5Q0/d0pX3zR3f
	 xi/3ht4ZjE6DEwTp+GMFbVlu2rqPSem9gBU+Nc7HK6fX0zl+lBj9TeT/hu+i5HEU3A
	 2uzMnSZHieM90C6SrJslVFSZwr7oNfPTjjroqqPbXptIKFaiUrqhEXodXc2NMXYHmq
	 PLlLq0wBxbNtw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 850A680F76;
	Tue, 15 Dec 2026 13:19:20 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 9A1B51A6
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 06:23:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 8B81580C98
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 06:23:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lmMan932OqWa for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 06:23:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6DBE780C94
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=205.220.168.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.168.131;
 helo=mx0a-0031df01.pphosted.com;
 envelope-from=balaji.selvanathan@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com
 header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1
 header.b=Dlz1NzRD; dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=jWUiycNS
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 6DBE780C94
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 06:22:59 +0000 (UTC)
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BF4tlEX1465256
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 06:22:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 g8qumFwbFIJZseZi8wGiMf9pCcgXBHr9UZY/B3S2pck=; b=Dlz1NzRD21C0ZZGw
 oUcUQdU0WhKuTxtcnDtjIzbMlmNDy1zf03dABaM9apr6g1fZw3GMm5PJs3etbA8L
 6LCgnvrahJb2d83Qebbq7tfDgQPyUgQTaH0kz6tMA/9N9AyXc6b0RznT/ak3DJSJ
 /wrp9LH+wZ+cbHlheCSkB2fp7jJaewWTyXa2xLa0cDzNPzz81x/LaM6fH8FrQtia
 ze/xZY3+T9OVTNCRTrkgwAT7VQ5yByIgAC3f9KlKSVlnTxM7qe1bm3hGIRdIeqwE
 VMV6/PPbG+wSqnOUjjrv7qhfmdEmb5AuPa1bwixUSzaV1Fos6AWDqHoxHVOTbGAc
 K0FC4g==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com
 [209.85.215.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjxy4096c-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 06:22:59 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id
 41be03b00d2f7-cc4ac5feaa4so269223a12.1
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 22:22:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797315779; x=1797920579;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=g8qumFwbFIJZseZi8wGiMf9pCcgXBHr9UZY/B3S2pck=;
 b=jWUiycNSpIr1JrUeBZreplGofd+GhRHenCPN1E87vfjWIGlqnjv9x/HdDF+Jhtg9Xd
 E97weq6MAz2xEjyttjP4F+xOOnrkoFMMpfv+T/Le47b1SgyehQ9cAru2dG9fmDPe3TQA
 GfXj8CWVExHrH9tTaRvgF9wipNEsahhkfAZt3JZYkkwGbUwCTnoWnKZiYsiE/031ATQq
 WtYtJDva05f68kNJaquVKmTptCUmquxh6QvIEBVSlWrGvX6RT3Og+0erkIFlqzI3GQmV
 /ZQvhtE8bPWK9ujdT87lN2xO/55jnLp6IeUkQRlUSBQ0n6AJ3INdiMYcZP03Ss4kDJen
 mQWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797315779; x=1797920579;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=g8qumFwbFIJZseZi8wGiMf9pCcgXBHr9UZY/B3S2pck=;
 b=1/t52NuWgMEzig/Vj5fKxXIVu3PODOx4vCfhWhwFGphpoRHCK3SImr3s2O2vIBOkM6
 fn8rOWdxhXDc5XaDavtD4KegfJGsW9zKRb/d5A6MsHKCjQPiUIThRMPVi40go0VtqOPT
 xuGMgNwnJQDnKV/ksFdIe6jM4+nOPk3YQAj4T1OVx2fFthGJVDztxP6L+EQyJg78I6iX
 UtywwCwqQJof0RjPNgH7vSaSaCMjieR9zlcCY6c3T3fplbAoCd0/69+5COwah5tbnz/G
 6HhS8aF5hoMys1jNPcZzLAtcprxsQu3Rxjd1WfbJoKQupL0cVITEhDw16m8Ez69VXMPu
 BIdQ==
X-Gm-Message-State: APuU4Z93QPlhJDacq3ArKLYuXFH/F6UXTcS2yvY0mwGn9CXNmCG2DpnE
 T7rdHCImsm0rhTS3gZ3+ZY24g0et98G2iKkY/k62TExBpaUnl90ZBZfbkNmFDPvEMzKRV7neJhx
 hDCvDSJztRIj0Hv/GEG4oYr6Hx2z9UBR/g/8PJ0OyuWpUhLukGzi7QXwOtoinPPLi9d2+AtE=
X-Gm-Gg: AZFdTZcGqb92aDGlsy2oEE8/jCT+QHFwB7+oSjZjr9g1jzPh+xt7gvIUga2CAXGZenK
 naICE+F2lKLfpK6pOmpziPouMZ+E/kiDKl58yxh2fdCwiLKb4Q3kFuMbiCR49crWqq6d3AJFskH
 PKNwubdG5rPc3TbQTRPV43ByMxRJNSYsKY5hCFuXCNJU3jMvYYcKuPgBsrwMHcJi5q5gTe9/erU
 DvUIfkxV04/O95FwqS37E4UCnRjTeZYFOsZJmSOKSMg3XXjtZW60hHSF3RH9cyjAdbl9/qH2xi9
 8TbYyyMkfJfXDxXdxOf0SGtkRa1Ilp6UpK2k15PAONT1tQVLbV0ctvB0xDiEQn+YzwqZxP7qhFF
 FJRcg8roiZnsSA3MG2e79MyTfS1mfAKR2/gCt0fqlcAnNF7PjZdcydxrxVRoml6ICipCfXbNTFA
 r6KvBNPf1WPLpeSAtebCUt6X1YVVNlAjbt9dkG1nmgWxQq77Dzv/+CIxArrk5ZRU7pSyOE9AIgh
 oku
X-Received: by 2002:a05:6a21:1644:b0:40c:70dc:13ab with SMTP id
 adf61e73a8af0-4270870e6c1mr1151685637.80.1797315778671; 
 Mon, 14 Dec 2026 22:22:58 -0800 (PST)
X-Received: by 2002:a05:6a21:1644:b0:40c:70dc:13ab with SMTP id
 adf61e73a8af0-4270870e6c1mr1151645637.80.1797315778150; 
 Mon, 14 Dec 2026 22:22:58 -0800 (PST)
Received: from hu-bselvana-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef799f8337sm844034b3a.21.2026.12.14.22.22.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 22:22:57 -0800 (PST)
From: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 11:52:12 +0530
Subject: [PATCH v6 3/6] phy: qcom: add SPL_PHY_QCOM_QMP_UFS for SPL UFS
 boot
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-spl_ufs-v6-3-4059f4af7bfc@oss.qualcomm.com>
References: <20261215-spl_ufs-v6-0-4059f4af7bfc@oss.qualcomm.com>
In-Reply-To: <20261215-spl_ufs-v6-0-4059f4af7bfc@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797315740; l=2217;
 i=balaji.selvanathan@oss.qualcomm.com; s=20260213; h=from:subject:message-id; 
 bh=tDNs6qzZavEdlTlniSciGZg0UrHaiUkIjI9UChhKQo4=;
 b=Z/VQR67cwgX7NPCApJSIbtD75Uq9INxnaKkFLCbT8mpWPE1XfowCPGiAUFKf6kT+ERdvt7sUn
 3m0frmeb8AdAgQqAg2HqFOXGGjAsvQwsUB8xJKF/VPhGX+9vjlFXwqS
X-Developer-Key: i=balaji.selvanathan@oss.qualcomm.com; a=ed25519;
 pk=CDpYiUU3SH7KGEtsBvY2tBGPiWfMxqWJF0p2LftOfnc=
X-Authority-Analysis: v=2.4 cv=c4Y+0h9l c=1 sm=1 tr=0 ts=6b20dcc3 cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=KKAkSRfTAAAA:8 a=2JwEUUrR8hw5j8-u2NYA:9 a=QEXdDO2ut3YA:10
 a=bFCP_H2QrGi7Okbo017w:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: EC0FBqE_045A9oza8XwtpwdlkVFR4U6l
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAyNSBTYWx0ZWRfX62BvU00AeNzO
 Dv5URZ7XrHbPbJ7jZBxjZbqQrk7tJRh4r4NhAA2kGcQG3nVafphHESmeZi+uoXNQrvOS+/ijl4b
 LE7e0mTCzDvJ0pvCw/u0NI6Jon7n/AFP/SypgOiKWA1+YYyARQbBlwBTzmpuzUAbnpUiLCUPmpl
 T+Fw4SHrGBYf0aK3mwg8nBwylbC59N+IuCQiB8T60DXB+Qo7Vj3VqxgnZLYTsWQGYwmlrkEgjqj
 6CGYP+mPCiLKf/OYU34/fCH7RZ3eVELNP1Mnk1Q1tnAFWNL+DCmU0awl1P6ZWAeh8wk/GtgMJEl
 pCPdbnwdS3kpogvmoSnKUuEIcXkTVMsuzC9ZMNywv3vPzDxpZSKpGXHZlQ3c2yz6U/FoLTLK0sh
 H07rwjZt9M8CHllPXk5kzPMQA9vLOnSRyTRWeWUGLdp9Zo4x/fC0XPzjY+knDJTVmfkcnzwCtax
 EHqSw+nzRhWwJIlXlRw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAyNSBTYWx0ZWRfX0AkKm5OumUbX
 obVctxMJxK5irge+m86AGIVwn1M46Y8seC3kH5o1+KfW9h4z8hdeNCcXA4SgROsTiCW8GBDwB3T
 r4SMB/jdKWAkDAdOfCeitOgV8pKEgCw=
X-Proofpoint-GUID: EC0FBqE_045A9oza8XwtpwdlkVFR4U6l
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0 priorityscore=1501
 adultscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150025
X-Mailman-Approved-At: Tue, 15 Dec 2026 13:19:13 +0000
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

Add a new SPL_PHY_QCOM_QMP_UFS Kconfig option to enable the
Qualcomm QMP UFS PHY driver in SPL on Snapdragon platforms.
This is a prerequisite for UFS boot support in SPL.

Switch the phy-qcom-qmp-ufs.o Makefile rule to use the $(PHASE_)
prefix so the correct config symbol is selected automatically
for both SPL and U-Boot proper builds.

Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>
Reviewed-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Signed-off-by: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
---
Changes in v4:
- No changes in v4

Changes in v3:
- No changes in v3
---
 drivers/phy/qcom/Kconfig  | 7 +++++++
 drivers/phy/qcom/Makefile | 2 +-
 2 files changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/phy/qcom/Kconfig b/drivers/phy/qcom/Kconfig
index 1fdadaccb12..8890854f3f0 100644
--- a/drivers/phy/qcom/Kconfig
+++ b/drivers/phy/qcom/Kconfig
@@ -32,6 +32,13 @@ config PHY_QCOM_QMP_UFS
 	help
 	  Enable this to support the UFS QMP PHY on various Qualcomm chipsets.
 
+config SPL_PHY_QCOM_QMP_UFS
+	bool "Qualcomm QMP UFS PHY driver in SPL"
+	depends on SPL_PHY && ARCH_SNAPDRAGON
+	help
+	  Enable this to support the UFS QMP PHY in SPL on various Qualcomm chipsets.
+	  This is required for UFS boot support in SPL.
+
 config PHY_QCOM_QUSB2
 	bool "Qualcomm USB QUSB2 PHY driver"
 	depends on PHY && ARCH_SNAPDRAGON
diff --git a/drivers/phy/qcom/Makefile b/drivers/phy/qcom/Makefile
index 714013dc572..ec99fab4468 100644
--- a/drivers/phy/qcom/Makefile
+++ b/drivers/phy/qcom/Makefile
@@ -2,7 +2,7 @@ obj-$(CONFIG_PHY_QCOM_IPQ4019_USB) += phy-qcom-ipq4019-usb.o
 obj-$(CONFIG_MSM8916_USB_PHY) += msm8916-usbh-phy.o
 obj-$(CONFIG_PHY_QCOM_QMP_COMBO) += phy-qcom-qmp-combo.o
 obj-$(CONFIG_PHY_QCOM_QMP_PCIE) += phy-qcom-qmp-pcie.o
-obj-$(CONFIG_PHY_QCOM_QMP_UFS) += phy-qcom-qmp-ufs.o
+obj-$(CONFIG_$(PHASE_)PHY_QCOM_QMP_UFS) += phy-qcom-qmp-ufs.o
 obj-$(CONFIG_PHY_QCOM_QUSB2) += phy-qcom-qusb2.o
 obj-$(CONFIG_PHY_QCOM_USB_SNPS_FEMTO_V2) += phy-qcom-snps-femto-v2.o
 obj-$(CONFIG_PHY_QCOM_SNPS_EUSB2) += phy-qcom-snps-eusb2.o

-- 
2.34.1

