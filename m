Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09BD8606A322
	for <u-boot@archiver.kernel.org>; Sat,  5 Dec 2026 15:58:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=DxcQBnMF;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TcLJpKwT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cQAHvHbn
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 40E0881101;
	Sat,  5 Dec 2026 15:58:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IrHWBTRw6EfJ; Sat,  5 Dec 2026 15:58:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org ACC5D81199
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796486297;
	b=hfbhh8i6v+EUYj1bUZtpjjVOV6p3IQCdfSQmRMFK5UUwCud4ZUpqMreZHWmzcq3IVnTX
	 yMGuaH/i4qjZ+ubF8h7JghTep61N3b3uRaoCvgsQFCBlMaLV0go4lF3mlcYfYQHWy2M7v
	 UclB6Uj0GoUQ1/m6oN6jcsasgqsBS2vly03edUB1/zd1YBSl2OgsV02TUoQbtQ1HTX6Mv
	 K4bKPEDljgwhCkaOi7eVQwCaNnEGvIrr5zn+2Wx2xHJKfO7N0oW+0jVBKfMdz8uAwJZuw
	 OcXJNel0+qYGk7uSJTJzGpcTalpcsaoPGUdt2JAlR/xEz0bItC+4CLG7MROYT76nM4w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796486297;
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
	bh=g8qumFwbFIJZseZi8wGiMf9pCcgXBHr9UZY/B3S2pck=;
	b=fW1NPP3ZTCph7mWFCY/ADtsTQON3E1xMACMkEjIbQck3fBHcpaZ7oKP7VVyqAvKB5ZzK
	 gIljxx4VfoGSi9Hu0eguMhGjzB0RTCZcq/QPuzB8+CctjsJVEwnEPorpNoA8oLZvxqafI
	 sitmT9j13yB3dekvuuNMNJn77RYU3fj/V+AXjBp46Kczzev9bH/T+CBHEBqv/BRZGFeHB
	 fqTlfcp5OttCYLbibR26Wub6rebNke4i80/3ylTND+QUxK2W7l1ZCeSh4lQD+jD2sySCw
	 vYkr8bkXfzwVvAnEnpj5E2WvTR6xkGu9hT0iQmQOLd3SCUNynkYcz4QcJb2Oa+bFKzA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796486297;
	bh=g8qumFwbFIJZseZi8wGiMf9pCcgXBHr9UZY/B3S2pck=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=DxcQBnMFzUmqAeOuCBn3Ft19x4ieOXOAQlTeMo4hn7IZAQQM00wvrxOVpWrTWkWVj
	 9PNyx7zbQGHercS82GAARiCGUqvfv92Z8TX7x2UMXcBhc/jpJJ12wXVjEUkShPcIEq
	 RLxfulF9S7u9G9dNKM9l1fgNLdDNzprb/5feBI7AH1YXGcrDVkWWZeVcYDNBImnS6F
	 jvROeBmNr5yLshJ65OHRrMiYNkKxFENit2CiH8KBbxcGTnRs1/qfnDXPJMm1bLC3xd
	 rz4IxYLLS2dtUCIgzsByWN6EXYuflRB9JoP7ycMMjnGj/czbYnPdPoJzKABmGhXppB
	 CMYtTUK8+xHNQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id ACC5D81199;
	Sat,  5 Dec 2026 15:58:16 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id A2A53158
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 11:31:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 87E1A60658
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 11:31:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7G4Xw_oAYOQk for <u-boot@lists.u-boot-project.org>;
 Sat,  5 Dec 2026 11:31:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 677E3605E8
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=205.220.180.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.180.131;
 helo=mx0b-0031df01.pphosted.com;
 envelope-from=balaji.selvanathan@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com
 header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1
 header.b=TcLJpKwT; dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=cQAHvHbn
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 677E3605E8
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 11:31:20 +0000 (UTC)
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B597ScN3592985
 for <u-boot@lists.u-boot-project.org>; Sat, 5 Dec 2026 11:31:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 g8qumFwbFIJZseZi8wGiMf9pCcgXBHr9UZY/B3S2pck=; b=TcLJpKwTtOGEYwcn
 6Q/Jh2M3WDxBpx61/uOB2KO5w44ScATSmlC0TJf/YyehTZjMdAIjqflt0d4Dzwz8
 0QkuhZylOIBSU6C2BylKwtaZNuI/ljmgeP18jyMbr3+vRoYk5HuuRS5q70IVU14A
 vivixsjShyg8Nc8+CCBadzoHx6dIJRezbIvRhVePVwF0PUL9BMkyonxc1buAmM04
 1oW7PayEyfdOF8AtGT6t5gDa9BGlUs91NH9V1Z4Qz9wiZu83jvZ+rdNUGi/sCZHJ
 JRv8vjFNFSNc/dqVzLAxJz8UqPc7xuQH9FBDDg+Gq+dU3Zmypd8qhTRLcH9lBF/F
 XbhE7w==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbnvrs0b-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Sat, 05 Dec 2026 11:31:19 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id
 a92af1059eb24-1b5d5f81059so2009799c88.1
 for <u-boot@lists.u-boot-project.org>; Sat, 05 Dec 2026 03:31:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796470279; x=1797075079;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=g8qumFwbFIJZseZi8wGiMf9pCcgXBHr9UZY/B3S2pck=;
 b=cQAHvHbnnWZeQszXrZ9iNmdiKBzscy1Ty1Ud8yoNq9FT21Zmc4oN6c1l23N//uHKw0
 JMl+cztr/iGsXGsEtT4WjfilMdsxM6F++ISjjZYtBm8f5C5L+KW8+8zUZSs4sVJs3dvq
 RdJOm008Gu9gGhRQaci7Or46E7NXVtAtakL32ZW1nQkpeDETfh+Av0PcWOcNYLaZwDnO
 dTvZs+sT6jeHooQZhCUUq7WUHEUc6USi97/HfqswNqvHiMP4bpH+IJoLu6PYoFIV43Sk
 bemTBFko0ZneeUrbx3LchbXImfzeuNi1l1LV4ROiCTWV59LNpOs3ljryJ90vAzGRExJz
 UJkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796470279; x=1797075079;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=g8qumFwbFIJZseZi8wGiMf9pCcgXBHr9UZY/B3S2pck=;
 b=gxyHz8vj04uU0o6IZfpf47/v7IQgFfT1S5p3D7Med393lZTAEk7jmBSv1/XUC7RvbK
 Ub1L51IyOgTV1PGoU+4uJiNtVmnEI9UBLDIUIWr3N8lk/8GhCcN/Y4HXMFg4M5xFJacy
 /cFUT2NtMpNHdsd5osEWr1zaJORVxmJgrRzkxBTmOEZCz1z3KNjy5M7438D0DWmrPg54
 Iprqi4jyjZErUrp6KmuLDAE0PUH4aN1ftc2Q4n6qCy/VYylLRLYI6+xng0hovHlYW5JO
 d/MQLDvtX+8/rG/TbchoBkfc9MA9OUZufL6KKJPHMc5xfWB8UnXmKtRKJNOjdrs59h2T
 eUlA==
X-Gm-Message-State: APuU4Z/Nb8AZ9q/3R4axAVGY6eaPUTovgSQwx25vF2bSyyI8r9zlD+DA
 GV6dC5FAYUbjWXFmNAcKAFfUYalhoc9BUWOndUymWZGSIbfR6cWNedOxl52K845sstuzVQQxnUU
 P48UeSwKHzxMHXyJuarUnJbhek5q8xIBtCbYYc3zztq82DnRTrQdrLySqrKwShNfpByS0CBE=
X-Gm-Gg: AZFdTZe5xJsC7O/l/cU40hbB7NXGWIJkPEGXdZFnRFiXGwTfWEshiFk0MOpgqZ46Fop
 SOyJmukXjcuxsV4S2HugIuF7QNiCBLtXnqEd8LVuk7GGRfls8LOSD/LWkpacyYVINc5MXbSDv0c
 9rccpx7RVym9FQagax1IZsAiYlIigr4Pc/IflONU5afDIlniNJo+dCthQ1QM3JGLXiVmqCmQAC4
 ZMMRhHYbLL/n4+nBDj19kmCCIAV+NvO1t7nE1uZ2mbfmZyGTRE0URSwc9P5V3A8g3waVDZvc2X+
 8Z5O+PgU9Gb7SS9JWkN5Xe1bsVmlY7/lyHpbcOj42XIf4hH9+j0Cato0ESqvhks2UDQrIpJPP+Z
 iFD3ebr3oxL/cFT+LjAdYd0u/falwaAJoOKEXVb/6RSGmgtcVs9O93XT8k4dqjygxHZHAf/4Mwy
 dsKOfCq959dQAuCu8KPv5UvW4cpZxLXtl9ayptZJyAXatZ3Lo4jzAYZZNdCDXJ7K/V3mCHDEERe
 JOVSQ==
X-Received: by 2002:a05:701b:2610:b0:1b5:1005:682b with SMTP id
 a92af1059eb24-1b5d710671dmr4043287c88.7.1796470278507; 
 Sat, 05 Dec 2026 03:31:18 -0800 (PST)
X-Received: by 2002:a05:701b:2610:b0:1b5:1005:682b with SMTP id
 a92af1059eb24-1b5d710671dmr4043257c88.7.1796470277939; 
 Sat, 05 Dec 2026 03:31:17 -0800 (PST)
Received: from hu-bselvana-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5d6480265sm16224179c88.14.2026.12.05.03.31.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 03:31:17 -0800 (PST)
From: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
Date: Sat, 05 Dec 2026 17:00:37 +0530
Subject: [PATCH v5 3/6] phy: qcom: add SPL_PHY_QCOM_QMP_UFS for SPL UFS
 boot
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261205-spl_ufs-v5-3-307188d68995@oss.qualcomm.com>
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
 Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>,
 Sumit Garg <sumit.garg@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796470239; l=2217;
 i=balaji.selvanathan@oss.qualcomm.com; s=20260213; h=from:subject:message-id; 
 bh=tDNs6qzZavEdlTlniSciGZg0UrHaiUkIjI9UChhKQo4=;
 b=0Z6kGJdWE+1ORMt0P7FKmuwJjg9QfqFnoEMqrUgZtZp3x8NW6K0uSyMTHB17YeaHIhudeBeZH
 ZNdxvBpZWVIAo4/Oo2vFwwM3bTGyHtUL6jN84rcXR1/tHc86V4BfsXF
X-Developer-Key: i=balaji.selvanathan@oss.qualcomm.com; a=ed25519;
 pk=CDpYiUU3SH7KGEtsBvY2tBGPiWfMxqWJF0p2LftOfnc=
X-Proofpoint-GUID: XKLs_Teu9-6U5RbGWs5sIP3bdp-UokuM
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDA0NSBTYWx0ZWRfX3n4BmqZC/acc
 4Xy1/dQRuUhAfEJYQYEOEPbkGvawBs2ATBtMwUUU3qBYJm50TSCuP6AMwOaPIGbRikAbfMlzgqZ
 jG+1OH0bRgbkKmj+P+Q3kjwimTAYPh8lnRzIl46wh1RVSXSQvLySHrxQBqKaYoBkfFJ42EWS2vW
 lOIHU7CJ3RCI1dbhf6y3XeD6AhRvYpLKaIXo4Lj5PAaIo7tsMvNjnGx7KYuWsBaadFK6JfmYL0i
 RpJ2z37Drnyd9H16+jnUS3e8hFCtrwa9QEgJ+qdmh3oxg5iIZQwowSwcOc7jJa/e+P5394WJ4Fi
 VycMwdlzlyp5hnqwb1mmAo+PQdbUJnxnbj+gmOJmWsYH/kdbKOuhN408vo+NCQyekjIb5ette1V
 E8j+8witCjmjQfsLewaVVw4lDUWR0oab50SCYXmseRt7j92pOFjkWFMqtB3yUaDky/8Za14cDd+
 EnGL2WfMirIsTMZ0LoQ==
X-Authority-Analysis: v=2.4 cv=N5e8hG9B c=1 sm=1 tr=0 ts=6b13f607 cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=KKAkSRfTAAAA:8 a=2JwEUUrR8hw5j8-u2NYA:9 a=QEXdDO2ut3YA:10
 a=Kq8ClHjjuc5pcCNDwlU0:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: XKLs_Teu9-6U5RbGWs5sIP3bdp-UokuM
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDA0NSBTYWx0ZWRfX2dhfS1IRtrwz
 VILRNGlu7+ab1caZg5nh2L2po0LN6ngVfAjeGreJ8W4CskC/hT9rekNz4TXWf+WMmLBmwdJ+5VX
 hDtrt9zb8M+Pu9jsSGQfySAvrDSWCtU=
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

