Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CFB2606A31D
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 13:19:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=saQd+8H1;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PBrBdsD9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VTxkEkCC
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 367BF60BAA;
	Tue, 15 Dec 2026 13:19:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TMDagFqLiKoK; Tue, 15 Dec 2026 13:19:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4E8E6608E9
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797340765;
	b=jJXPGoN7/henynIz05jCyfqNKerszUvEfyzXHUIKxr8RythinAvE9xz3C9YSbTUUgZbY
	 u2CyZVBiV7fUeUh5fQjXTSU5HIqDmc7Exl2HRVjSWDDLPkloV1si+xU+RdwHO0ian5Yzt
	 JwikLuJ2Q6ZBNSMNGuzzMQEajxaB+rmXlX34NrtuQ4fS5if495o7KkAZAG8z7umOgDa6V
	 GcTMXNS2DnaCrv/hyY0pD+8H6MU37DGAr/+qO1ur2kWgqxTMv6eNf0NzbiQTHGBPnVXDV
	 5XQFvu14mNJurmv03MZJKn4F7Z7evFGxGRHEZimG9MmP+jf74X2VpuOSj4DGyMOH1UQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797340765;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=ILwy0k44yfIJDIYqjnd+ybaPOE4Kox2aUgv72pKf1Ls=;
	b=mSKtgdU+CYEOvvAZUu2rkxEq9A1OLK8zsfJUYPjrde5OlukBfTLarsO9ch6Ccev+/ZrQ
	 NUQsVwqGlBQc4cpAiyoyI3Tah/MpmE7tLvR34rsdlfXZ3ju+aId75W1igy6nBqAlPxbTA
	 OT2yiT/IOM2W4jfwTBkDdCwxiZcOU9qh2ehV8U0HuAgQV62qyILJ/owMadD1DNaSKPxW6
	 mhIRBIYszlf7lOi9yOHbTY9UCFHLtVA4nuAr4eGyoA0shnDVxKZuGr9TtYRATJwzhBp1p
	 WUp6/+VAiOnMyahliwiGTNjRQeAAAKonXlZBSMSJ0/7ZMm0R065l6A3u5lYR2TdqfNQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797340765;
	bh=ILwy0k44yfIJDIYqjnd+ybaPOE4Kox2aUgv72pKf1Ls=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=saQd+8H1gYMXn9S9bHYsWsOYkpuI8ZULcVjFcv3lneayuNq0yh9TnKBUbPZ/c3bjX
	 z6M3TyyTG1xY0XKimGxuKhzx2WkwUmN/IZa6sHi7QVqEdjyEVK5wp8CnWL3o4neeoM
	 MjyUwwVf19H5N49BzAsAGdYfwp3KvvAodr8y/x9byVM0jy5boTWAMhKh4dvwf6q3G6
	 Rbi1/W/bRG/A+9r672R+WPJvtZ22WTX5FE7LhgPDdWwXosNPgPV2+OvNObmQ8EmUSm
	 43kooDw32dn5q6U/uGzVBiFFgnaYI9dZgzI4R3aT1h4K9N5r4kc6YdZ0oG9lyzdUJN
	 gE8KDlZJ8KKNg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4E8E6608E9;
	Tue, 15 Dec 2026 13:19:25 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 8B4D5D3
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 06:23:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 88A9980C98
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 06:23:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id thjwwaBai_b1 for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 06:23:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 97B5080C94
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=205.220.180.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.180.131;
 helo=mx0b-0031df01.pphosted.com;
 envelope-from=balaji.selvanathan@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com
 header.a=rsa-sha256 header.s=qcppdkim1 header.b=PBrBdsD9; 
 dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=VTxkEkCC
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 97B5080C94
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 06:23:19 +0000 (UTC)
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BF3GEmA3333491
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 06:23:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 ILwy0k44yfIJDIYqjnd+ybaPOE4Kox2aUgv72pKf1Ls=; b=PBrBdsD9NPpELDht
 Cb/KzQ4I3HXIW6gHSpDr5qzgohfZY5+AR/pSYQWPcfodzwHomwXaogGJbtpIILTd
 s6sF5OsSqwPPG51kOIlKv3tnRVK0c35cg+C3E4B3prNfJCnttiMhUaAc9M3vy3Jn
 zSJmPPeRVleewE5Nyw/9Pnq96kbF1s3vLyAM9ugriOijnGAKYqMszgBhrNvXNFK0
 FhibhrJXka6IGcHq94WpBCKF9eErZGE+BBu32W0ltZfdnxoDrTdJ9qC3HW4tOGWV
 z1ecxJJ8vFTBcyglJPap6zbLv65sZ5da7DsRwq6iWk97vpuDGT9RLZu4B0+IgOxr
 mA21dg==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com
 [209.85.210.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf9fc5r7-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 06:23:18 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id
 d2e1a72fcca58-8e2baaf7599so532612b3a.2
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 22:23:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797315797; x=1797920597;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ILwy0k44yfIJDIYqjnd+ybaPOE4Kox2aUgv72pKf1Ls=;
 b=VTxkEkCCDrTWk2hXQWkI290I7smPdXOA+/wwvPT0q/ANh9c1DxFj9lJgmVzLCGMYh9
 fyAalbNSnb9QDpiV/dz0ohstWNXYXfO/a4e54O08jRYlogpZte2wUaPWbXYS0WSbbSDC
 iTlJTHA4z7y4HgwmwRbCqSUfGTgYptip/vwqg8w3Xo9GNl2u9XB05lKm/S/VUWKuiltK
 9MzNiULRABN7zAuQQJ1bz3V1vg4aeAND6a3yYZntUJgrwJUPIhp1W6toXel7xH2oxj5z
 Y7XojBlCCGwrICSxdtLhTfOAp9yvttMc+hC3yzc+lsc4she12MUbX6x9MTMVTQJQlc/C
 wIQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797315797; x=1797920597;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ILwy0k44yfIJDIYqjnd+ybaPOE4Kox2aUgv72pKf1Ls=;
 b=hTcRuVVoqmTuPtTMExNt9Myuke5OMdx2EZyvOlRABjT2YJjrSbKh8lJqixF6FXWwIG
 FKgBzNg4LbHhcgPh7WiCl/vTtOE4q+390K1KAuof1NKj8EhN2Gkp0b03aUOZp9YxzPpj
 8z/MB80MIG45k+JsSFZl1XjrGkm2BEjl9sZApnuCsNb+tUEQR4r7zVE8tNFQb9WESaeA
 eVGQKuc6V5mSR4RM0ovSrXvTvDWnlW89TV5eN7+tQZJDLfIYO+77PTdtq/MVoTWeijFC
 KV4FUeAAZjy0m6UIxqwM3Y3wOlkOnyu3LHzaL3MZ4UtU4QMo+DgxF7MwEOZzACJSVfVk
 GNdQ==
X-Gm-Message-State: AB4q+uHg5OkHWd1/ii48QOU1gtLdx7nr/kdWcOtTd/QoSCXbhwgzQGv6
 sXimivRnL0PF6UWobqA1WObcFjcM3IcQVKveiJcj291U2RSRkD8+UKehUjCU+s90x8EcLIFUBIp
 T67Qwq6Qc9+iYNorhHJkCib/WHknWWOPZwz4RVxSOpBmvtf0aNapdAKMQXChdiqelInRZiiI=
X-Gm-Gg: AZFdTZfhBLULMUFdOP4yJQLoyRjgVlKxc5NdSyhWPeobKqEckDj+mdOO7De/GhSXA3j
 AwkwzSk/7QtC6k/MORaWT7qLC3K37/KeXtPGZu7md2oP8rzBNEyU1VTLISOYdlSDkPIoGJEmPH4
 Eo+h7VEl5WJUcr8KW7IBnAZc4b+tju+7YEfCF6IXwWQDiKpwIrslGtIE4PCfip1F/NAjSrVKRmL
 CtaDA4hgd8hARwfbAT+KFU6WszWU9CHNEeI7WzP1VOE9QAkRYEkygcAYhDeQqmn195S3HwOXWS4
 F3mIm9rFUBN1T+upebCS/i+xXzSoQfbRSBlVtklw7GsAP8SBM6/+DKBRiHmJCJfqDmU/9l8gBh7
 w69HF/fl+RSwDvujjFGhLOcgMsiQCIGKQqVeEHmjGFHYiEMjzFAer+Wsz2qvrr49DvSLCrZ3+1P
 DXjkwbYgckbhRV3ntuYbApLNnyvrNDS7DYQ1P40xJ+36xGAntcA7YZAwa4mJsw7TIrxfM+TZV7P
 djU
X-Received: by 2002:a05:6a00:4392:b0:8e0:8606:43d0 with SMTP id
 d2e1a72fcca58-8ef4f7e4cbemr1067464b3a.47.1797315797460; 
 Mon, 14 Dec 2026 22:23:17 -0800 (PST)
X-Received: by 2002:a05:6a00:4392:b0:8e0:8606:43d0 with SMTP id
 d2e1a72fcca58-8ef4f7e4cbemr1067411b3a.47.1797315796641; 
 Mon, 14 Dec 2026 22:23:16 -0800 (PST)
Received: from hu-bselvana-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef799f8337sm844034b3a.21.2026.12.14.22.23.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 22:23:16 -0800 (PST)
From: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 11:52:14 +0530
Subject: [PATCH v6 5/6] part: introduce SPL_PARTITION_GET_INFO and select
 it from consumers
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-spl_ufs-v6-5-4059f4af7bfc@oss.qualcomm.com>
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
 Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797315740; l=5259;
 i=balaji.selvanathan@oss.qualcomm.com; s=20260213; h=from:subject:message-id; 
 bh=zLu/EdKgbHpJhF9NBNAF4J+jaCE2pNdlUcNXPSBQBDM=;
 b=TRzEMF1wRoPFfGfu//bX8YuiSdX3CtHMQonq5xoyBucQrFRwSEsEox9aZiHtZnIyO4ESUfWlO
 rAIYIP6EeZRAbco/WJEVB1+YB6YLw3uiQ5Ywnd6taJ+KjVU8uC4zFnv
X-Developer-Key: i=balaji.selvanathan@oss.qualcomm.com; a=ed25519;
 pk=CDpYiUU3SH7KGEtsBvY2tBGPiWfMxqWJF0p2LftOfnc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAyNSBTYWx0ZWRfX/qxjrCtilYRq
 V8c+8ZLUfBULOe6IDKcbk4zRIPTnbFUw6M9XUEOBakys7MK5zhZ9UZDJ96oF3ZMBbOPAYnJda4X
 xAnGvhBPHi73BFINgHyKlizNH9Q0gk34+76ksEDq9ebnkub0advbN7CceT1CISWIZGWdgEihqYN
 u0xpHpl53S7Ek1Vh85VC4EQehnNlmQB5R8v2/KbQwCKnb1/5jSgWCNYEBPgd0sx5LUKIH2MQGeO
 MTZZSxRYDFXmo3PYrOyq81o0Lqjj3TWTbv4xmjQIv4t5kshnsZxYRl27ehnRAVHuny3VEickk+S
 OafKLdTu2gFM0O5liA/oSvAB+6/HArW7b84iviQUDuZ1n/FgRs3SzB9u6GXfzMZnMLE7NHvz9Ji
 2I7yUJyg0vdqVNtyveaUwZciSu0iqp5MT40n/VQiILttMMdvLcLh1eeXbD+uZjv9Sy+vtsSAGJe
 NXuML1VXn+37bPgQApQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAyNSBTYWx0ZWRfXzanPJzqElD0g
 JaRp2+O3gP5X+L/x+4VEG6V1eaYBNBB8Kbzj10aYBnQhTZPTTTEyngObq2N8Wv02rqU+pcKvcZT
 aNaVXeNTWvlkQjVSwykdMv9dj17Y9AI=
X-Proofpoint-ORIG-GUID: FuoUiWcACEYFA6DnqaYacUd6gxl7_-w0
X-Authority-Analysis: v=2.4 cv=Ds7Da2/+ c=1 sm=1 tr=0 ts=6b20dcd6 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=IpJZQVW2AAAA:8 a=EUspDBNiAAAA:8 a=NRupMOoDgSfQtlUyzaUA:9
 a=MXElfAv1IR_rDEdv:21 a=QEXdDO2ut3YA:10 a=IoOABgeZipijB_acs4fv:22
 a=IawgGOuG5U0WyFbmm1f5:22
X-Proofpoint-GUID: FuoUiWcACEYFA6DnqaYacUd6gxl7_-w0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 lowpriorityscore=0 impostorscore=0
 suspectscore=0 bulkscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150025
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

part_get_info_ptr() in include/part.h resolves the .get_info partition
driver hook to a real function or NULL in SPL, depending on a list of
defined() checks for the SPL features that need partition lookups.

Add an SPL_PARTITION_GET_INFO bool symbol in disk/Kconfig and have each
consumer (EXT4, FAT, SquashFS, MMC raw-mode partition, partition type
and board-selected partition, and UFS raw-mode partition number and
partition name) select it.
Replace the list of checks in part.h with a single check on
CONFIG_SPL_PARTITION_GET_INFO, so a new SPL boot method only needs to
select the symbol to get partition lookup support.

Tested-by: David Lechner <dlechner@baylibre.com>
Signed-off-by: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
---
Changes in v6:
- Also select SPL_PARTITION_GET_INFO from
  SPL_UFS_RAW_U_BOOT_USE_PARTITION_NAME

Changes in v5:
- Also select SPL_PARTITION_GET_INFO from
  SYS_MMCSD_RAW_MODE_U_BOOT_USE_PARTITION_DYNAMIC

Changes in v4:
- Replace the ad-hoc part.h OR-chain check with a proper
  SPL_PARTITION_GET_INFO Kconfig symbol selected by consumers
- Drop Varadarajan's Reviewed-by as the approach changed
---
 common/spl/Kconfig | 8 ++++++++
 disk/Kconfig       | 8 ++++++++
 include/part.h     | 4 +---
 3 files changed, 17 insertions(+), 3 deletions(-)

diff --git a/common/spl/Kconfig b/common/spl/Kconfig
index 279ba237da3..a345d9c9ba4 100644
--- a/common/spl/Kconfig
+++ b/common/spl/Kconfig
@@ -575,12 +575,14 @@ config SYS_MMCSD_RAW_MODE_U_BOOT_USE_SECTOR
 config SYS_MMCSD_RAW_MODE_U_BOOT_USE_PARTITION
 	bool "MMC raw mode: by partition"
 	select SPL_LOAD_BLOCK
+	select SPL_PARTITION_GET_INFO
 	help
 	  Use a partition for loading U-Boot when using MMC/SD in raw mode.
 
 config SYS_MMCSD_RAW_MODE_U_BOOT_USE_PARTITION_TYPE
 	bool "MMC raw mode: by partition type"
 	select SPL_LOAD_BLOCK
+	select SPL_PARTITION_GET_INFO
 	depends on DOS_PARTITION
 	help
 	  Use partition type for specifying U-Boot partition on MMC/SD in
@@ -591,6 +593,7 @@ config SYS_MMCSD_RAW_MODE_U_BOOT_USE_PARTITION_DYNAMIC
 	bool "MMC raw mode: by board-selected partition"
 	select SPL_LOAD_BLOCK
 	select SPL_PARTITIONS
+	select SPL_PARTITION_GET_INFO
 	help
 	  Select the partition at runtime instead of using a fixed number.
 	  The board must implement spl_mmc_boot_partition().
@@ -771,6 +774,7 @@ config SPL_ETH
 config SPL_FS_EXT4
 	bool "Support EXT filesystems"
 	select SPL_CRC16 if EXT4_WRITE
+	select SPL_PARTITION_GET_INFO
 	help
 	  Enable support for EXT2/3/4 filesystems with SPL. This permits
 	  U-Boot (or Linux in Falcon mode) to be loaded from an EXT
@@ -780,6 +784,7 @@ config SPL_FS_EXT4
 config SPL_FS_SQUASHFS
 	bool "Support SquashFS filesystems"
 	select FS_SQUASHFS
+	select SPL_PARTITION_GET_INFO
 	help
 	  Enable support for SquashFS filesystems with SPL. This permits
 	  U-Boot (or Linux in Falcon mode) to be loaded from a SquashFS
@@ -789,6 +794,7 @@ config SPL_FS_SQUASHFS
 config SPL_FS_FAT
 	bool "Support FAT filesystems"
 	select FS_FAT
+	select SPL_PARTITION_GET_INFO
 	help
 	  Enable support for FAT and VFAT filesystems with SPL. This
 	  permits U-Boot (or Linux in Falcon mode) to be loaded from a FAT
@@ -1674,6 +1680,7 @@ config SPL_UFS_RAW_U_BOOT_USE_SECTOR
 config SPL_UFS_RAW_U_BOOT_USE_PARTITION
 	bool "UFS raw mode: by partition number"
 	select SPL_LIBDISK_SUPPORT
+	select SPL_PARTITION_GET_INFO
 	help
 	  Use a partition number for specifying U-Boot location on UFS LUN.
 	  When selected, SPL_UFS_RAW_U_BOOT_PARTITION specifies the partition.
@@ -1681,6 +1688,7 @@ config SPL_UFS_RAW_U_BOOT_USE_PARTITION
 config SPL_UFS_RAW_U_BOOT_USE_PARTITION_NAME
 	bool "UFS raw mode: by partition name"
 	select SPL_LIBDISK_SUPPORT
+	select SPL_PARTITION_GET_INFO
 	help
 	  Use a partition name for specifying U-Boot location on UFS LUN.
 	  When selected, SPL_UFS_RAW_U_BOOT_PARTITION_NAME specifies the name.
diff --git a/disk/Kconfig b/disk/Kconfig
index fc30c13cee2..7a02c48365c 100644
--- a/disk/Kconfig
+++ b/disk/Kconfig
@@ -26,6 +26,14 @@ config SPL_PARTITIONS
 	  partition table types shold be enabled separately. This adds a
 	  small amount of size to SPL, typically 500 bytes.
 
+config SPL_PARTITION_GET_INFO
+	bool
+	help
+	  Enable this when an SPL boot method needs to look up a partition
+	  by name or number (part_get_info_ptr() resolves to a real
+	  function rather than NULL). Selected by whichever loader needs
+	  partition lookups, rather than being tested for directly.
+
 config TPL_PARTITIONS
 	bool
 	select TPL_SPRINTF
diff --git a/include/part.h b/include/part.h
index 1dc510cb6b1..7c885928b62 100644
--- a/include/part.h
+++ b/include/part.h
@@ -463,9 +463,7 @@ ulong disk_blk_erase(struct udevice *dev, lbaint_t start, lbaint_t blkcnt);
  */
 #ifdef CONFIG_XPL_BUILD
 # define part_print_ptr(x)	NULL
-# if defined(CONFIG_SPL_FS_EXT4) || defined(CONFIG_SPL_FS_FAT) || \
-	defined(CONFIG_SPL_FS_SQUASHFS) || \
-	defined(CONFIG_SYS_MMCSD_RAW_MODE_U_BOOT_USE_ANY_PARTITION)
+# if defined(CONFIG_SPL_PARTITION_GET_INFO)
 #  define part_get_info_ptr(x)	x
 # else
 #  define part_get_info_ptr(x)	NULL

-- 
2.34.1

