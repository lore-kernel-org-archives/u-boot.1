Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03049606A322
	for <u-boot@archiver.kernel.org>; Wed,  2 Dec 2026 13:30:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Goq4IHi8;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Z7/olJIP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Odozw0GC
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 76CA681090;
	Wed,  2 Dec 2026 13:30:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zg3tt9T8SQtP; Wed,  2 Dec 2026 13:30:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E509A8104F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796218227;
	b=QSusYP8pw02DNax7KQMNp9c058sRlRmatuEBkuNcEFw9v9Fgj3AJYKq5Vy7qVuHA4wq9
	 SADGzCQqViMkNyQUyZ+jrLJeDJGTTHhjGAWbKdszIFBOk0mz/GFGjVLuSPXLFpmmqg5hF
	 IPoLclxLEfH0PVKC4MxKwnrb0ADMYoBcazGlpzzG3WlYFLvyOTv4ZFI18++gZIaYW7vIc
	 cQsHjLseGjPdaNcVWnQnCN9SNhM1TRYXreCI51eDN6m/GqTurgq2sgN983PFVAUsiBrqd
	 lFJpIIykEpW7/WT/tSi1dcBlRmCp/efgc6Qa4e3o83hjJyw60lL/qaJ+tUYyFc8UpKw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796218227;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=9jmIPQwz+bBkJJFF0rTvN7VovPTv65XcqICtFHj22kQ=;
	b=MI3a6c9rDN6HpQGeQ7GquTMFO7p88mhSMwR/0RMgrCPs5G+85zczUnuv1xxYaSny2r6V
	 1KTNIIKwQVgOktjKGBfim7KvZGZY89p+F679t8SY0uR2kyzJ3Ta7DqGNhpITF/qEKkJ/H
	 spJbjjwN8oZ6RlehVbViZ5UgbXHMk0MVM9x6XQp6BuFTqRMl0iff6/wDl9wBUp/YowG+v
	 6pDvhcEgcSqL7/iSfinX7Yhs7M3cOInxIR+O5CqDmBDW9f3f+VS5WAgP2I7C7kf0qoeA4
	 wWiDft8AD/n1fAXRYNLsZou01hzFb8JX6TPlRtLse4qP+gc6IOScuqRCv1EYYjhgqbg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796218227;
	bh=9jmIPQwz+bBkJJFF0rTvN7VovPTv65XcqICtFHj22kQ=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=Goq4IHi8ldBZGU8Ln3vMz1qgvHxbA4YbXh9Zw2YsQtPXlM2K0SuzJ8luN6lsSUryo
	 pQ7/qsbqtqu/f/SLExG83r9wMvYIO3T1SJ2CExlI7Mk3x2eJjOVJZTIQ82+O/9y8hS
	 J/LvjM6JJJtjt4CzH4eB8RquvCWqsvh7HMtjFn1RGyY5/8VzTN/zUKtlgcSKn01fSo
	 5QKQgk3DIKu5twD+0OCvg0ciXM0xgpWe8EZJXOJ5jsVpxS0/iX5q8I7/5bfJJHMlEn
	 DEOBiGXYVYBVyph1TZZ4h9PiZiuyjuXN1e5fC8Wk/7HQM8YK7g/0HZ5/P4xFHqi46z
	 TDMja/KHaeBNw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E509A8104F;
	Wed,  2 Dec 2026 13:30:26 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 8FA173D9
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 13:28:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 8183040179
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 13:28:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oG4pX8t1dATC for <u-boot@lists.u-boot-project.org>;
 Wed,  2 Dec 2026 13:28:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org DA49D4008B
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=205.220.180.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.180.131;
 helo=mx0b-0031df01.pphosted.com;
 envelope-from=bhaskar.valaboju@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com
 header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1
 header.b=Z7/olJIP; dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=Odozw0GC
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by smtp2.osuosl.org (Postfix) with ESMTPS id DA49D4008B
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 13:28:08 +0000 (UTC)
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B2B5AYp2144114
 for <u-boot@lists.u-boot-project.org>; Wed, 2 Dec 2026 13:28:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=9jmIPQwz+bBkJJFF0rTvN7
 VovPTv65XcqICtFHj22kQ=; b=Z7/olJIPQn+5uaQiy8ChNy901ZmsywhxG9E5Vk
 bc1rKadqWHuLUXBFaJxYyEP/GW87p07JhlMSQo8FuljfYWu7A7ZtjLlBcyOXWLhv
 2KSIctRAyDRzux9/QJOSRywB+jPiFrRDsPJjpr/0xsN7mX3QkA18lDRKC4iJxJ1i
 EV4ARP3je2ntQDmddc/lPY+Ngr8QgcHvDP1CTnN9+3QZmMNvGTxupjsYd961Hdh0
 zKRz9NrrSyKbCekjogHzSf2MOT7ypcBtCXT9h6GBvpwl4LhCEV/z8CtEzekK4MJs
 HKzLnCGmSHFt3sladb7kvEC3gReBOK26Gm5L4PJj4Sdi+mbw==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaj56gg4h-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Wed, 02 Dec 2026 13:28:07 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id
 a92af1059eb24-1433ca9c2bfso426097c88.1
 for <u-boot@lists.u-boot-project.org>; Wed, 02 Dec 2026 05:28:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796218086; x=1796822886;
 darn=lists.u-boot-project.org; 
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=9jmIPQwz+bBkJJFF0rTvN7VovPTv65XcqICtFHj22kQ=;
 b=Odozw0GCexKYjYgcRJnSEWrB2lApnCTQxZGC1clciR4icks5C+yUvV4sdI8KLQTVIR
 0nJmRc5Ko/J4ZhgKunB66dCuRLn2Zg6dWYH5jD+gfm/a22kITaRAX8uXAnA8MxaoGJ6A
 +TTmD8J6VqDhV+u7Vlaub4vMDEDs531jcTKHPO/Xgz8rcDbQ+EJggTDEsaN9sSMyu4n0
 UIZrtavhW51Bgi2kZWbwm2CB2VPERYEqs7Mwt9sjv4/bhXqcVSeXftecv1Zt+G+m5qn/
 4RgMISin7q3p2zHSFCoOBqGd9hvgtJtIuCdVLsncSup2BrEOKQ/RnDlfSkRoJnuohGEq
 N1Mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796218086; x=1796822886;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=9jmIPQwz+bBkJJFF0rTvN7VovPTv65XcqICtFHj22kQ=;
 b=owSyp8AEEQXnKwj+vt3ic5WjXiXpT/dVWE2KB2PlXH36g+J9hztCaO1HfKfvSyxMDp
 Drq3YzhVkHF9DphYjrUNlGJVuPbiCVB5sDfkf86OhUHCfCAYor9oGjqp3x+eZ9hEo4hO
 NwP3pIYpddgl2weLpQUkE4mw+nPwh9PQ2RvCNjMlZ7Uh/3x7zTk8hZ2iY1f8ZINcntR9
 rwphMOgYPgbuP351ZYSSC45zRi8Uo3ZYlqrcn/R1gX4EAhAMitK/p0GNPyif1RJ5hZ3B
 e7p7ezxaup353DSxxMUR6llYw56NoMvNIMa/dorQuJ/WJOt3dtr+m+5+2yPOUsFJIgFy
 UdQg==
X-Gm-Message-State: APuU4Z/ce0kX8+NJsGbLXoHoXOBri1PPYYIcP1CVnPDiWBEo45AidiwU
 sKb1Fu7aWWskEnx/BdvQx1A4AnBQ2McsdDsoUA39NL9JY8DT/8dul17Jn51qJwhw6zwYa7hc9JI
 WsfC/pOVcgrzgbMNc+B3GteLBnZEOKBUkWVdmh95AIuAPjzkRn5Hd02pizUsU2iIoYj4F2uQ=
X-Gm-Gg: AZFdTZchXoNyQLOPDSZoYpuOkvWonvu8CsIORiNgqOddIiRMwfvST/GMQ3rJOEovfkq
 gqE/LlMrtw59sLkONv2Mt2jzEdfou5TaTJfm8+et4C7MeoHELwfgqFV47VjB32v+WoX9p1Aw944
 VYk64nb2AJECGcaIwd8aoDzVudslXZMw6F3OzThe+VTh5XOsIVRIWOct1VD19pihWbEBTA9avc1
 4HzOs8heeHvfkTNyaCVd7G4Nhe7CPL24rZXUdpIbzylhUWF5c0sR/B6LSOtStpbaK9Z1RQaTc6K
 ZjN4zf2sDPAH6gAdDl6iiKqt3h+wpKwB5WxipH1o288wpAU6wBn7J6McJs2lREqUGq1wkywbojF
 pN16Hj7iUdXZh3q2VfC6JIeiM8qZtn0RepArbq2DKRLpkI9nFAusCtfN6GpBCd8n/bK5IZhi8I4
 UHTPoZaPvbqGQ=
X-Received: by 2002:a05:7022:f516:b0:17f:641e:7f6b with SMTP id
 a92af1059eb24-1b556850c86mr52014467c88.1.1796218086412; 
 Wed, 02 Dec 2026 05:28:06 -0800 (PST)
X-Received: by 2002:a05:7022:f516:b0:17f:641e:7f6b with SMTP id
 a92af1059eb24-1b556850c86mr52014433c88.1.1796218085767; 
 Wed, 02 Dec 2026 05:28:05 -0800 (PST)
Received: from bhaskar-desktop.localdomain ([106.222.234.87])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b562a82b3fsm116347684c88.5.2026.12.02.05.27.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 05:28:05 -0800 (PST)
From: Bhaskar Valaboju <bhaskar.valaboju@oss.qualcomm.com>
Subject: [PATCH v3 0/5] ufs: Add UFSHCI 4.0 Multi-Circular Queue (MCQ) support
Date: Wed, 02 Dec 2026 13:27:43 +0000
Message-Id: <20261202-ufs-mcq-v3-0-b24e163aa980@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/22NSw7CIABEr9KwlqZ8iuLKexgXQMFibLHQEk3Tu
 ws12o2bSSaZ92YGQXurAzgWM/A62mBdnwrZFUC1or9qaJvUAa4wQwgzOJkAOzVAzAUnTNID4wa
 k9cNrY5+r6Xz59DDJm1ZjxvOitWF0/rVeRZR3Xyv/WSOCFUSC1zU2lHOiTy6EcpjEXbmuK1OAL
 I94w1NsOE64oawRdE+IVPIPvizLGwX90Tz2AAAA
X-Change-ID: 20261126-ufs-mcq-29a936b4869f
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1MyBTYWx0ZWRfX4RGmqV7tR2wE
 Cnb/INwuiJ+UcvVSydA3K0lzOd8cjIBRUOom5e0wna+C3WSq9fanZLAZ/U9VAaO/8aGW/d3lsDs
 SXab7AuHZi/1NFWozSvafUFMu+T60qhzLfb9r8Nnp59glL8zWQ0Ivt1Y85Un1z3xG0ncaDrNSGn
 8DGivh61kZZxvbPeBFU0astbjrb6jCzBjKXo0KWbfVBJl6v20g9BHn5d6EfbceFbmwjIogPMD9r
 KGuv7mSr7m/hYOEF/RLFi7uh3/IyFVpzGtndUYjIVQlgoabcsBcyDUnxkTYh8lT3vxf3GpHPB2M
 UzALi28p5qtf5vwTYUD+SHFHYgJcwxAm/WZOjlF/VdeMeGuIYrjJ10TxPAmGG3pG46fcxlSvP3i
 dRAoPA31CA2Xp3n1A3phE/Cz76N1UWoxlBEkOUW8ltO6JnGNFSMftQUr816lnD8tlr2uZHnPdqu
 ake7P0dlBd9m3fcFI9g==
X-Authority-Analysis: v=2.4 cv=OtXaWC/t c=1 sm=1 tr=0 ts=6b101ce7 cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=rhAvW2LpFdk2y8TNhmGq6w==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=KKAkSRfTAAAA:8 a=cv0NpnUfSOIOBEBcz-wA:9
 a=QEXdDO2ut3YA:10 a=O8hF6Hzn-FEA:10 a=vr4QvYf-bLy2KjpDp97w:22
 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-GUID: -ygBIzrwd8ksmkuElzFs5otj5zDuhH5g
X-Proofpoint-ORIG-GUID: -ygBIzrwd8ksmkuElzFs5otj5zDuhH5g
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1MyBTYWx0ZWRfXy+ofZeeVinOd
 V3Y1DmTxcqRijA+EqzwxsT+0P/0WyyVnvC6GyVYF9halb17Mbpc2qawlHMqj0b8IPP+WV02oiM1
 eP046jMBZIl69MU24VXBxnEcYyfcfNk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 adultscore=0 bulkscore=0 lowpriorityscore=0
 priorityscore=1501 impostorscore=0 spamscore=0 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020053
X-Mailman-Approved-At: Wed, 02 Dec 2026 13:30:13 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds UFSHCI 4.0 Multi-Circular Queue (MCQ) support to the
U-Boot UFS core driver, with a Qualcomm host-controller implementation
as the first consumer.

MCQ replaces the legacy Single Doorbell (SDB) transfer-request path
with a per-queue submission/completion ring pair. This series adds a
single SQ/CQ pair (queue index 0) driven with a strict submit-then-poll
sequence, since U-Boot only ever has one command outstanding at a time
- there is no need for multiple queues, an outstanding-request
registry, or interrupts.

As in Linux, MCQ is used when the controller advertises it in its
capabilities register and the vendor glue can locate the MCQ register
banks. For Qualcomm, that is the "mcq" reg region of the existing
qcom,sm8650-ufshc binding. Every other controller, or a Qualcomm
controller whose DT has no "mcq" region, keeps using the legacy SDB
path. The MCQ path is built with CONFIG_UFS_MCQ, which UFS_QCOM
implies.

Patch 1 is a standalone fix found while testing: ufs_scsi_exec() now
returns the error from ufshcd_send_command() instead of decoding the
response of a command that failed.

Testing:

Each patch builds standalone against upstream main with
qcom_defconfig (ARCH=arm64, aarch64-linux-gnu-), with and without
CONFIG_UFS_MCQ=y.

Tested on the Qualcomm Nord SoC with CONFIG_UFS_MCQ=y; its UFS
controller is MCQ-capable and its DT describes the "mcq" reg region:
live I/O over the MCQ path, and the SDB path when MCQ is not
available.

Nord support is not in upstream U-Boot yet. Testing was done with the
Nord enablement series (v4) applied on top:
https://lore.kernel.org/u-boot/20261105182614.2405482-1-aswin.murugan@oss.qualcomm.com/
This series does not depend on it and applies to upstream main on its
own.

Changes in v3:
- Define struct cq_entry in patch 2, where struct ufs_hba first uses
  it, instead of in patch 3 (Neil)
- ufshcd_memory_alloc(): return ufshcd_mcq_alloc() directly (Neil)
- ufshcd_mcq_init(): drop the redundant mcq_enabled = false; the
  uclass priv data is already zeroed (Neil)
- Add Neil's Reviewed-by tags to patches 1 and 5

Changes in v2:
- Drop the U-Boot-specific "enable-mcq" property and its binding doc;
  detect MCQ as Linux does (capability bit plus the vendor's MCQ
  resources) and follow the Linux bindings (Neil)
- qcom: read QCFGPTR from MCQCAP and take the Operation/Runtime banks
  from the "mcq" reg region; return -EOPNOTSUPP without it, so MCQ is
  only used on controllers that describe it (Neil)
- Free mcq_sqe_base on the error path (Neil)
- Poll UFSHCD_ERROR_MASK during MCQ completion like the SDB path,
  reset the OCS before each command, and stop the queue after a
  timeout or fatal error instead of letting SQ and CQ go out of sync
- Add CONFIG_UFS_MCQ, implied by UFS_QCOM
- New patch 1: check the ufshcd_send_command() result in
  ufs_scsi_exec()

Link to v1: https://lore.kernel.org/u-boot/20261129-ufs-mcq-v1-0-1a9552f4993e@oss.qualcomm.com/
Link to v2 review: https://lore.kernel.org/u-boot/a445cb3e-a1d1-4244-a878-8ff670c3056f@linaro.org/

Signed-off-by: Bhaskar Valaboju <bhaskar.valaboju@oss.qualcomm.com>
---
Bhaskar Valaboju (5):
      ufs: check ufshcd_send_command() result in ufs_scsi_exec()
      ufs: core: add MCQ state to struct ufs_hba and vendor hook
      ufs: add UFSHCI 4.0 Multi-Circular Queue (MCQ) driver
      ufs: core: wire MCQ into probe, operational setup, and command path
      ufs: qcom: implement MCQ resource configuration for UFSHCI 4.0

 drivers/ufs/Kconfig      |  11 +++
 drivers/ufs/Makefile     |   1 +
 drivers/ufs/ufs-qcom.c   |  31 +++++++
 drivers/ufs/ufs-qcom.h   |  10 +++
 drivers/ufs/ufs-uclass.c |  84 ++++++++++++++++---
 drivers/ufs/ufs.h        |  39 +++++++++
 drivers/ufs/ufshcd-mcq.c | 210 +++++++++++++++++++++++++++++++++++++++++++++++
 drivers/ufs/ufshcd-mcq.h |  52 ++++++++++++
 drivers/ufs/ufshci.h     |  47 +++++++++++
 9 files changed, 475 insertions(+), 10 deletions(-)
---
base-commit: 40bafcab3bea0511eb3925da2f0fdc1df9758e3d
change-id: 20261126-ufs-mcq-29a936b4869f

Best regards,
--  
Bhaskar Valaboju <bhaskar.valaboju@oss.qualcomm.com>

