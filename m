Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F040606A31D
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 13:19:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=UDE/sLS/;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=a408AAEv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TrSCi3yS
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id CE44580F46;
	Tue, 15 Dec 2026 13:19:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id r0xVYr0ULAPP; Tue, 15 Dec 2026 13:19:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C0C9880F41
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797340753;
	b=KFiokSp9mpAdETMSCQvHckAWEB5hz0zwPBP8TCNYOLaEBAm8W9RpnBo4IvJM/DDJ5Tog
	 mKZzVmOzg6+E65fnWZzvfNg7I6WwUF/wXU8oKmAIcyKbH2OMbvicLrUlSk61CXsVHHHt1
	 +OO6D5RGD0E7A9ERcfsENEaluPONnZQPtmdZwBHYwBZvfxQu2xp3whXf+2evTdVe/OH9x
	 SsQz/VNMsbuGUliKhCfICsXhG43LmyMA/Ijz76SLNLAZbZ4KhVA4LBp+pOoop3o4rXIBp
	 /twXrMLNiB09OuNnvxR0jEjU8j3BkwdJAjgGnG6q4W0gn9ZB6GYGXj4fN1ByGozRk0w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797340753;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=AUxkqpGl6G+lODMh/PEBw6vGyeLHVRlZ9lX0nGw3Tzw=;
	b=euvHEu/gAfQey8fAqpO51xtBjyDmm/dyHzJ4VXjL9+zpzc3m/jbvsEU/wt61fCmodXj5
	 bY+TsGakgSo1kc2/x/oHwdOStyI4THUiWbjkkKU67kTbk5pxmmgrgT6LvuIv3JFODJZfm
	 PKLtGUjGlNvD3xSSw6qSunls6plOeHAvBjqbgDNR2zQQLB3xIV7bWUTQhvZry+KVfaoQ5
	 12g+Fox2qC9TD5nhI6mJOo9f6XiT+rQi1YvmqmgRLtWGLnw/rax+jadZIGCqa6ayF5R9O
	 vB1qYOuVhPcrhGCycoqMND22sXM4Bk7F5O/2SPQKv8EfwE+2/JltUnNLOssYwAp41nw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797340753;
	bh=AUxkqpGl6G+lODMh/PEBw6vGyeLHVRlZ9lX0nGw3Tzw=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=UDE/sLS/hml90TWyOq40KKrzod1LPmEXP6EBT+xnZYhgtTV/OlJk4S/TuBukrpAv2
	 46ClkpmP2u+AEO8hlZQ8xssBHidypo2qAmUl02gaZJ23ch3nYxWxzUkCQt/tTCTO9j
	 57NkF1R6EWYtd7Kp+MlBbqGS8h2Eoyalz5BQgYWRhzJqzzeBAEK4kEdKkCnWcpZR01
	 X/IcXNP9a7/NOswfn34TS4SLXtrZK/xriGvfsSOFKVCgKxDUhkAmQBzc1KNvgQt7Id
	 Kog4En/9AncuijQPv8/2rRSwCN/XdIYg165ZfsLiAYz6lmeadiQi/4es06n4kHLUkf
	 DJFy7uNFXsyDw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id C0C9880F41;
	Tue, 15 Dec 2026 13:19:13 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id C39FE13C
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 06:22:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 94E434062A
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 06:22:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EIQUQN56xDBn for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 06:22:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8ABC0405C4
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=205.220.168.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.168.131;
 helo=mx0a-0031df01.pphosted.com;
 envelope-from=balaji.selvanathan@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com
 header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1
 header.b=a408AAEv; dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=TrSCi3yS
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 8ABC0405C4
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 06:22:32 +0000 (UTC)
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BF3GT8g1867633
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 06:22:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=AUxkqpGl6G+lODMh/PEBw6
 vGyeLHVRlZ9lX0nGw3Tzw=; b=a408AAEvbi89zWGUrn8l0HJHT9W+T+wuMkduZZ
 OCr6jAA29X2I1e6wDuA9B24V6kraiWrGSEs5bOSdJ/OoQi+CMdTcBy4hSAhBDiGI
 LqZ+BG71aQFdghIlqBuB/JzGD/5LmX34CuozUbwc6A1AXIvF9Hmx9MBRBuqE4Vxv
 YLQlAmbw25uSzLph3z4bOnsRiGphadViGA8ACzT7x6FPaCJGFil2dpRg8An7a2ca
 IlQ+OjDDX4ADm2GpU9qs46x9IW+xOYJ/si9EOMcldrpZpFSsekc0pIJGzy7q+FbY
 CPNtZU8xaDGAKwhR5GP+AwNg8E4wkjRV1lGYcU6PCJmQ4ipQ==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com
 [209.85.210.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjegcm7k2-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 06:22:31 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id
 d2e1a72fcca58-8b60129a46eso437715b3a.1
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 22:22:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797315751; x=1797920551;
 darn=lists.u-boot-project.org; 
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=AUxkqpGl6G+lODMh/PEBw6vGyeLHVRlZ9lX0nGw3Tzw=;
 b=TrSCi3ySAV0EEKAgKezddkkVhG8GPKmmIRceIhJ974iiJSErG+qKz3Ldwrm6cB+2TE
 Qs8Yb0GUEEA4cJn/5IhwmcxtGhDTvhKnWhHpg1j8C3Qnh1nTBIcE5ih2CQ7VW0CB3v2t
 eM+IPJZEb+AZM8Sn7+GxcbvyBooTUkfzaZ6uYP8ihIMNSBaCXXnvpfunliv6sTPcRWMj
 6V/Apxy1APncSxGJX77zDtGaOCwgzDa4kfLyWh+89yEEiEkFnvup5DI+k7bZTQiZ6Sts
 /tCKiOQG4DeO2PUmQYF7pVRWDwZpWOIbX4AR5XvPde8bRFammYdpOKoUg3L3KRCOZox9
 Sxtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797315751; x=1797920551;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=AUxkqpGl6G+lODMh/PEBw6vGyeLHVRlZ9lX0nGw3Tzw=;
 b=DodgUsmlb4l0VW4UIiosmzwnFvq8CY6sCxj7uYj5j04rTBtG6rKKfbIt67QF0B8gBi
 O5Ye/dvikDQMSD9FUUTKzJ9tVrUNGMj8yzpF7Lj9LphyTUvGl79fKihBzb9hkKYIOKbZ
 P1Aa28iS3nevEduIT9ESh4DRYeFH6IrwRcdSGR2EwLyjGWh6AJqgfh1cCqRe/Fov07Ht
 WaNJGvQgVhXcHDrwVHwLhElLm4ndpewZ6dCdliR8kuqr7/qIRa4PGj8zeYuIiIn7YFhm
 UszKIcvV2SG2bYggbjrEMVCabKdqq+pqdZR+xwxwRQcNxt3lcMLxveWkWe49Qet3QRCu
 w1sA==
X-Gm-Message-State: AB4q+uFZOXMwEYld9kBnFzH2H6aPRJNuoSiHBCzvt27LdvrCyBnuL+j8
 3VrcEPjhPyicH9bknwXe+B3UhcrLQKLoE+1jQHRPmv5HoInp7S+KmUMpUiYwiCxSBpFWAs4LehB
 61vAcCBwNCsuESYoUwz1eWDxavvSa6g6q5lAi3Nx0CT/D5stfiXWLQfGmGBGJAKgMjrkZfBc=
X-Gm-Gg: AZFdTZfmumWZpxwfR7e7inA7kAb3x8kXHBKEHTIU2hsZb2fxw3Ij5/G8bdfDpL7KJmV
 JYINdKcQKfYYwrWh0JPJR9Tmp3J5orMuAhLX7bqjji01PWTpVp3t/02yuwMwL0rufWmlS+07Xoz
 qbNS++j0En/IF7qjvzO3/oRvqIQvt2YFzLw6z6+puBmGlca5JS2Tf4+wQ879iMzpJ+NxJC0y4X4
 vQ7Z3dSKM9nvm9ul9CrfjYShd6klgjfDZJ0HlJ24rioQQrLvFa4Ms/6TZ7rWWQV21+yx+XwgEGO
 LqWStrsZaSVovFSZqiC9e/IFulDAZkHTBXB/il9AHc+sBRbkTAERGPDuoSRuSXayfmaDM2+fOTW
 61ZNWK7bMv3GgulhQG3A7BLb5ueAFjAxW9MkdQJj7BDC7GZOtp1asAJ8RjrDEqrTU7iZMoX+XwR
 NKG4Yh4Lc1evvNfaxzrN5K2bpHV1oDgeLtEnhmyKaAWKl/WtSK1VugoVzWrUpIpFJQI9UFLujU6
 USL
X-Received: by 2002:a05:6a00:10d3:b0:8e3:ea71:84d0 with SMTP id
 d2e1a72fcca58-8e9e4d98f9amr6640937b3a.0.1797315750690; 
 Mon, 14 Dec 2026 22:22:30 -0800 (PST)
X-Received: by 2002:a05:6a00:10d3:b0:8e3:ea71:84d0 with SMTP id
 d2e1a72fcca58-8e9e4d98f9amr6640885b3a.0.1797315749984; 
 Mon, 14 Dec 2026 22:22:29 -0800 (PST)
Received: from hu-bselvana-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef799f8337sm844034b3a.21.2026.12.14.22.22.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 22:22:29 -0800 (PST)
From: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
Subject: [PATCH v6 0/6] spl: ufs: add UFS boot support for Qualcomm
 Snapdragon in SPL
Date: Tue, 15 Dec 2026 11:52:09 +0530
Message-Id: <20261215-spl_ufs-v6-0-4059f4af7bfc@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAJLcIGsC/22OQQ6DIBAAv2I4FwMIiD31H03TIGIlUbFsJW2Mf
 y96qJdeNpnNzmQXBDY4C+icLSjY6MD5MYE8Zch0enxY7JrEiBEmiaQCw9Tf5xawMMxwWxes1Bq
 l6ynY1r330vWWuHPw8uGzhyPftnuDElr9GpFjgiXlBWtIzYQyFw+QP2fdGz8MeRpoS0Vx6IwcL
 0SR9IKUVKlGqqoSf/R1Xb/BPZhs5AAAAA==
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797315740; l=4903;
 i=balaji.selvanathan@oss.qualcomm.com; s=20260213; h=from:subject:message-id; 
 bh=6/+oVvLis9qJzVmwsMcCv2Gk6H69WBqJ/jP3h4+I+Ec=;
 b=+PGQI+1zx2plSmZSYVL0aKf4NDitEpMGA8ub2GO7p3KZbJVOiTOmYG3jBfNWWf4osXB+yCt4R
 O0LFwdGVa4jBodOLT2q3KBWIYwCp8aelOeykBZnayjzrTS3luoCq97M
X-Developer-Key: i=balaji.selvanathan@oss.qualcomm.com; a=ed25519;
 pk=CDpYiUU3SH7KGEtsBvY2tBGPiWfMxqWJF0p2LftOfnc=
X-Proofpoint-GUID: eVdFGDd-F-O27tkevmEWyNzPPFOUYseX
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAyNSBTYWx0ZWRfX+RXICVkoDNQp
 /vESX5O7AhcvmiSr0NXzZvmlpC2PT/KCCKg5FacDYTOUaQ8zpOcbhIZhafJLV8qZZxAuXswbPYf
 A6tubQglE5M0eU3QuBmfw+Kfy/BrQJOv8fqpIEdQm9KY6WGMbOMcJb0mAcqsCTpdI2NFMR7YchM
 5R6lpZEpGVvernNCnjslgNn8uYjjdao3KoiR/YIzG/S4or/y/JlZCqXMDG+DudYG7vH1r9SBxkq
 Xjj2S+XVZHcZCj+c0e0T3lbsGB3X32O14W/fWvYmR+5UvtZrglvnTKpZyt0N8nGkUCbyl4lqUTP
 S26lygAYzrUdz/X809nsrkFuucikVBWlKU/MpdBP3cil7eK0pg3+DfMP/R4LY1SUn7StYZ2oEY4
 kg3jaaFgUpdcg1xvz/ru3J/BbvoKuxgAsQTLgRaW6dV7o2/Xs6B2yqxMUhZ23KDe4zecql9F9Vo
 JNRitMYz7SLbtlNiuXw==
X-Authority-Analysis: v=2.4 cv=cssOAF4i c=1 sm=1 tr=0 ts=6b20dca7 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=O2NOzhmUN6bVpr1tfpIA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-ORIG-GUID: eVdFGDd-F-O27tkevmEWyNzPPFOUYseX
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAyNSBTYWx0ZWRfXyKqzsnJ7EiKt
 KoJXwlx1l/pji+WW1zvj8/dsp6a59j1eSl0H3UPN/rnR2RO18qLc3mxuBxOEmwqgaYZQOfOloS8
 qReVYHPXg56WEg3dcwh5oe+tQkjgCuo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 adultscore=0 clxscore=1015 malwarescore=0
 priorityscore=1501 impostorscore=0 lowpriorityscore=0 bulkscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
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
Changes in v6:
- Split the UFS partition option into separate partition number and
  partition name choices, with no fallback from name to number, and
  rename SPL_UFS_RAW_U_BOOT_PARTITION_NUM to
  SPL_UFS_RAW_U_BOOT_PARTITION, to follow the MMC raw mode layout
- Drop the dead #ifdef around the partition name check
- Select SPL_PARTITION_GET_INFO from the new partition name option
- Drop Neil's Reviewed-by on patch 4 and David's Tested-by on patches
  4 and 6, as the Kconfig layout and loader code changed
- Link to v5: https://lore.kernel.org/r/20261205-spl_ufs-v5-0-307188d68995@oss.qualcomm.com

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
 common/spl/Kconfig                 |  62 ++++++++++++++++++++---
 common/spl/Makefile                |   2 +-
 common/spl/spl_ufs.c               | 100 ++++++++++++++++++++++++++++++-------
 configs/nanopi-m5-rk3576_defconfig |   2 +-
 configs/rock-4d-rk3576_defconfig   |   2 +-
 disk/Kconfig                       |   8 +++
 drivers/Makefile                   |   3 +-
 drivers/phy/qcom/Kconfig           |   7 +++
 drivers/phy/qcom/Makefile          |   2 +-
 drivers/scsi/Makefile              |   2 +-
 drivers/ufs/Kconfig                |  12 ++++-
 drivers/ufs/Makefile               |   4 +-
 include/part.h                     |   4 +-
 lib/Makefile                       |   2 +-
 15 files changed, 174 insertions(+), 40 deletions(-)
---
base-commit: 3257d2b37be49c8570b31c0f56adfef15671f76b
change-id: 20260615-spl_ufs-5c2c4eb327aa

Best regards,
-- 
Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>

