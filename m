Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F28ED606A327
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 06:15:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=LBGrmT5g;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=J/29Pn55;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MIwGWwlw
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id C753E60722;
	Mon, 14 Dec 2026 06:15:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id f_RSuQhvgiVj; Mon, 14 Dec 2026 06:15:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 814826070E
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797228900;
	b=M94cGbHh7lyytsa/6ppheJkWHUN4UwGgSlwtBvEg4cDgWjFsylk83i+kLyT51JyyjuN3
	 XAVAde/4CxYUth0ezOXqK/w9snCAuwpZT7GHeN3RYRG/3qkHDni+XDGJlP5GQJWbezNDA
	 /QfQvwRbep97oERxmvyumW8E+W9wHLVvKS2P8GD/EzcPv9sWl/ZfprK2xGG+6qG3aPZ3A
	 sqjWe1feIhrrDIgKEueXBL3OAdMnZ0IIG1HUxrd+UZBulq/asrpsCRjLRRTl3JJnkmV2d
	 3UjAV1ZSUGAO4fIaDZcJIofueohKqIIA6Sd5ImNbabeqthLxyxlULCwtsha4ft5gfKw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797228900;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=FE1dkzfLKF7NF/Pk4atPAPSwVrSjWvOYyVPE2uv5QjY=;
	b=dWthrSYZuCBf08ONl38E6V8AZZREVCnkslre8TPO1MBe2neU3jF4DEzdKuggyBt7UYGc
	 TYkwV512HFUxLh8RmjEbjZNsZ29w7vpc/8r3omKwcnmzBUllOAMDuNkExmRP7ItzLFZdZ
	 lMFwInUWJY8BPnyuEmOdZ6oQapDuNqvBigqEFdVNttfjBYkhYmQvJ2g53aplBVQZtPkeJ
	 vQiV8BiNUJeraCn+j6hQgWMWZ5cBMwRgF60WKFRqN4fwIe2XKo3QRQZs4JyiZ/PbGp5bY
	 C3BiwmCtfmzuFsTyIa+8wn9JoBhK88QXMcafyNEv/pkkby373sfxaxXJRYL4K4prMyw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797228900;
	bh=FE1dkzfLKF7NF/Pk4atPAPSwVrSjWvOYyVPE2uv5QjY=;
	h=From:Date:Subject:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=LBGrmT5gxMDzCxVWq0wneaF7I+aNs7dg8Xnp3KIypftQQcF0xg3UbOsXafRKklWoD
	 zTH2pZWR4oZa+TwnTlyXZnOh8KvQWY6xyPagRRc7tc+Gd9NbXLJx4ZMAGj4kuiOnSG
	 3puS9s9r6ETiJJs9aCk/2qqCA8SJE2UUdNO/1FBGNtk32IIbQIsdimKegqsg0EbKxs
	 q05jHFzBcAlVi7FVpyjZZFmQ59ri0JeBJv6WxoRj6MGMSUM0yyxM/cClHzFgvitFvY
	 4Do55LgijVwVFGk/DZfBzXLaBu8o2EPeZnK224NlMY+oRgc4jzYygEWKJe/ZoANBdS
	 ANNkkhG32GgIQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 814826070E;
	Mon, 14 Dec 2026 06:15:00 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 97F63762
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 06:14:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 8D3BD406DE
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 06:14:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ND1Dg2tonF5H for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 06:14:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8B18E40662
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
 header.b=J/29Pn55; dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=MIwGWwlw
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 8B18E40662
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 06:14:55 +0000 (UTC)
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BE3f6nT051811
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 06:14:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=FE1dkzfLKF7NF/Pk4atPAP
 SwVrSjWvOYyVPE2uv5QjY=; b=J/29Pn55PBMzhpH9NAt6eBFYBrDJ1jbLYOV+Hv
 cPG/l+iJgUWfRaE6D13vzkDBa4BK5NUHxmnX7uyRo+OUqU7ldOKwqDoN1Og6vsT/
 e+WWhsrNkAmmoGfFqPnuL3GhDNAOSsF8i5Ox4ySQ6nuQCFGzAQhPfbOUfQ0/lD2J
 HDIEzptMsb3v8IDWM5pOMDEQpOZRhpUYRukf6wJ8azQym1jvnC9hixLl4jNygEHZ
 Fe57H8eINgRKvGEU0s7TUfgQRqRcOiMBWv1aqflMBuAdFuE0vVdYl1knMES45mc7
 fgkXioziyx0e6alOjb2mp9UAyY5RIgFPcSv4fEdu9k3B4d+Q==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com
 [209.85.214.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyj34ktv-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 06:14:55 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id
 d9443c01a7336-2f4d184de76so4903785ad.3
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 22:14:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797228894; x=1797833694;
 darn=lists.u-boot-project.org; 
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=FE1dkzfLKF7NF/Pk4atPAPSwVrSjWvOYyVPE2uv5QjY=;
 b=MIwGWwlwYGb/u5EspQMUmSY7xk8QcrbanrAj3I9L1PZ9+t98b8CLHdMK015amM0iQQ
 GjZ7D2swyMu62wBRCo7VgVcUSqtOy+IrUlzX43W5QA4r04wAxfZOe89LpHDTh11GB7dp
 QfwmgzlMPzgemiDYy8poHRQHgI1JVXT7VPUfriMAnk8pL4zQRBOh51iGtuM5xmJiwbeG
 e+WYzIuI2MCypRL36nSXJUgKbdGBxFHf8pSThcQVAnxjsm+0B07EQg4w6Hi5hj884vh0
 /NvmTLf+GVFWWirGPKG2lJx56TyyPW0CG36jtQv6JnDYhdE2z+JJO1OVAwCvwI7t/hq1
 5oJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797228894; x=1797833694;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=FE1dkzfLKF7NF/Pk4atPAPSwVrSjWvOYyVPE2uv5QjY=;
 b=Ayjoml5S0xRHLBSvYciLmBd60ffwiehAZytO5f1AIKT/ekUSuUCuhcKO1wiVU13i3a
 TyfVzQi5JqeqXyLxbF9WIfrFmubQlp/wqOPs2OFX0I/sq4wiBZ4G6VXkwAnzuzxYsyGg
 8owCl1XKqy4D/CjkxAsBKprYWAp4eM+/L+46DBvB0TBYMynG8ZhjMW5FwF86FnlrDAIZ
 0fLEkYL26V1ym+rllPCJr6/fRcIlR9wrrWwsceSKP/s0Q4XnuyKpV1fqiQ4/zQ87whtH
 7QAeDzdkdqRExWRtpUwvnhkWV5Uu87WYT/QEwP0rmEF+HbTSJ/j/a5f9tybhn7EQ+tXd
 hIaQ==
X-Gm-Message-State: AB4q+uHaFrtrSnxcyJ35HOCc5zo9OQxaFJ5YqyyvQJkXL7UfftmdNTCd
 mgtq9FzbQDRaKgfIXBsr4q5l4J0Fh+l6zMwYmkWD96rjR6CtDM12PnlBrSV9HcEDSDvWtkaLED9
 b4HqD+pydYPlWp/z6IwuWwl2J44Z5nrSFULwEFa9m5Z3VNR3akhWxGcYHtqMD1ey9JXMURsU=
X-Gm-Gg: AZFdTZd1RXJjO0kupgHMPzgRHLfUT7gwyaG3Ps1dsWwPop42xkcd95JU32fkXQUc/wh
 ytHaBebxZst3S5vh4SlSCG4GEap1IhQgPflk26Ky0rxa6vyhGuRhGMGKZh5HwxNBPTx330ckGcs
 PI4TCbGMqBWyHTRLWWsSbIcp6/uJFRLgdBFJJ/H2oNFAtFpZ2ubvZOGbSw0cfQyLC6qGHTfuHjh
 N8l5lgClQVScrU7fFPg5fwNyJmRsReHlRt0WkJ/wIdRakOjHIBhiVEWxdEonibiRVOvnNqAZqi3
 U1ZvTy+U3ILbgC6lR5M+OXbrEiOZTVIJNxg6e7dF4nxYux336UlFQuJD0pAWZsE9FqXqVlUCfpx
 7dB7BhxKOMJbiR4l+im6eh2hyjSfCTspXjEs6ZYdU2UmuljbzyQ5cuXMBpMCc/EQ50vjs1+Nwo7
 cpWeDmYuR6LKGn07FixW/9rpvmf9yOK/vxVEVy76+v8uJIP3ZgJ5AaBKdfvgOmaaOpwcj2G4yoO
 WuTFw==
X-Received: by 2002:a17:902:ef06:b0:2f0:e66c:4c3a with SMTP id
 d9443c01a7336-2f49f5526ffmr45943935ad.48.1797228894239; 
 Sun, 13 Dec 2026 22:14:54 -0800 (PST)
X-Received: by 2002:a17:902:ef06:b0:2f0:e66c:4c3a with SMTP id
 d9443c01a7336-2f49f5526ffmr45943735ad.48.1797228893738; 
 Sun, 13 Dec 2026 22:14:53 -0800 (PST)
Received: from hu-bselvana-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f4b3b71e28sm31940145ad.53.2026.12.13.22.14.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 22:14:53 -0800 (PST)
From: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 11:44:42 +0530
Subject: [PATCH v3] efi_loader: firmware: track last attempt status for
 ESRT reporting
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-efi-esrt-last-attempt-v3-1-27cc5a9d0382@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAFGJH2sC/3XNwQ6CMAwG4FcxO1uyboSBJ9/DeJhQZAkw3OaiI
 by7g0RPcmnyN3+/zsyTM+TZ6TAzR9F4Y8cU5PHA6k6PdwLTpMwEFwUvEYFaA+RdgF77ADoEGqY
 AhdDISZVctYKl28ml3mtzL9eUO+ODde/tTcR1+xXljhgROMgboRJtrpqqOVvvs8dT97UdhiwNt
 sJR/DBEzPcwAQiJ0bnkuqhQ/cGWZfkA8TySLg4BAAA=
X-Change-ID: 20260811-efi-esrt-last-attempt-62a10e7807f2
To: u-boot@lists.u-boot-project.org
Cc: Heinrich Schuchardt <xypron.glpk@gmx.de>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Tom Rini <trini@konsulko.com>,
 Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>,
 =?utf-8?q?Vincent_Stehl=C3=A9?= <vincent.stehle@arm.com>,
 Aristo Chen <aristo.chen@canonical.com>,
 Padmarao Begari <padmarao.begari@amd.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797228890; l=11420;
 i=balaji.selvanathan@oss.qualcomm.com; s=20260213; h=from:subject:message-id; 
 bh=H2wXjyyQQh9/fhAS27acb3PQ7Qbhq3mNmc+inhiB2oo=;
 b=ctdk7FS3KxF+MKES+eimWPDUgGHAlsOS4UtBt2RTT3fER/R/oJ2JxOOsvvv6kGnB5p43J/Bm4
 SIfwwWDNi6qCFqZKTTwbJwDGl/5XIIcJQ4D0YQo1+HWij2JqavVrotz
X-Developer-Key: i=balaji.selvanathan@oss.qualcomm.com; a=ed25519;
 pk=CDpYiUU3SH7KGEtsBvY2tBGPiWfMxqWJF0p2LftOfnc=
X-Proofpoint-GUID: 9xrwJTyFw3saL9lFnLqF3ajgf2Z2kwA2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAyNCBTYWx0ZWRfX8mUjgLWkhWcm
 SQm/ogN5zerk6vB/lIvC/QaeSMQZAryALncNvyOXFamqIIvgJ9n4wklKKybJKgVbaxdpkUBrAke
 j4RjNzYHrl6xNxZUpUEeYxnBQEJIzmJ+E3dccZKM6/FaT/C55/BGPBgtcsw6qjGxpgTxC7Jp6zX
 iGgcWRqE95bnFs5msC8iqOQ/3xR2qVKoGwMmi4oK7gUp5HYjS0vQxsRKJiyy/8oDDpC7LDfmqrO
 LQaEFeOPRlPkx7aYvhd/MpMvSWtoQRkhOa9f6YEmDos87HCYm74xj4gfLmy+VgOJoYQLMXhzTTM
 DwHxO5YoQRomnNxsje465/1GImbvMy95J4GISLN9inLygoq+qf1Ay28lqkDOavN/Z4wcb6CVDNU
 lLWBloaG903D1zo+D4n5eX4KWx+W1Dz07pWpmiGF+T8y9rjBVI2KR3e7bVqzuEyH6FYqDgZnKjv
 KThBJtfpIfpf95swIsg==
X-Authority-Analysis: v=2.4 cv=M4HYuCws c=1 sm=1 tr=0 ts=6b1f895f cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=jYrt-kyd6FpPolReoCAA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAyNCBTYWx0ZWRfX5YNkxKbdtdwU
 a9mTubFFaY7V4QCRZl98yxpPZLniLl4womAXHZcs4BHIIinJeWZccZk8xje+9UH8YSpBB+zFv0R
 0rJfk1bXVzA/DR95x/CrKGN3Xaj/ANM=
X-Proofpoint-ORIG-GUID: 9xrwJTyFw3saL9lFnLqF3ajgf2Z2kwA2
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_01,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 malwarescore=0 priorityscore=1501 phishscore=0
 adultscore=0 impostorscore=0 suspectscore=0 clxscore=1015 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140024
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

The last_attempt_version and last_attempt_status fields in struct
fmp_state are never populated, so the ESRT last-attempt
information exposed to the OS stayed at its boot-time defaults
regardless of what happened during an update.

Add efi_firmware_set_last_attempt() function to record the last
attempted version and status. And add efi_firmware_record_attempt()
function, which uses efi_firmware_set_last_attempt to record the last
attempt version and status and then calls
efi_firmware_set_fmp_state_var to set FmpState variable with
recorded values.

Call efi_firmware_record_attempt() in efi_firmware_raw_set_image() and
efi_firmware_fit_set_image() at every point where the update can fail
and on success. A query of ESRT then reflects the outcome of the last
attempt instead of stale boot-time values.

Also, fw_version is now only advanced on a successful update so a failed
attempt does not overwrite the recorded good version.

Signed-off-by: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
---
Changes in v3:
- Rebase on u-boot/next
- Link to v2: https://lore.kernel.org/r/20261114-efi-esrt-last-attempt-v2-1-f47a430a6917@oss.qualcomm.com

Changes in v2:
- Describe the last_attempt_version/last_attempt_status fields and the
  efi_firmware_set_last_attempt() parameters
- Track last attempt for FIT capsules as well as RAW ones, via a new
  efi_firmware_record_attempt() function
- Merge "track last attempt status for ESRT reporting" and "add last
  attempt tracking for RAW capsules" into a single patch
- Move "Extract FW version even on authentication failure" and
  "efidebug capsule images" out into separate standalone series
- Link to v1: https://lore.kernel.org/r/20260813-efi-esrt-last-attempt-v1-0-3be172f47d9d@oss.qualcomm.com
---
 lib/efi_loader/efi_firmware.c | 142 +++++++++++++++++++++++++++++++++++-------
 1 file changed, 120 insertions(+), 22 deletions(-)

diff --git a/lib/efi_loader/efi_firmware.c b/lib/efi_loader/efi_firmware.c
index 24e9719e520..735d1cae949 100644
--- a/lib/efi_loader/efi_firmware.c
+++ b/lib/efi_loader/efi_firmware.c
@@ -47,14 +47,17 @@ struct fmp_payload_header {
  *
  * @fw_version:			Firmware versions used
  * @lowest_supported_version:	Lowest supported version
- * @last_attempt_version:	Last attempt version
- * @last_attempt_status:	Last attempt status
+ * @last_attempt_version:	Firmware version of the last attempted capsule
+ *				update
+ * @last_attempt_status:	Result of the last attempted capsule update, one
+ *				of the LAST_ATTEMPT_STATUS_* values defined in
+ *				include/efi_api.h
  */
 struct fmp_state {
 	u32 fw_version;
 	u32 lowest_supported_version; /* not used */
-	u32 last_attempt_version; /* not used */
-	u32 last_attempt_status; /* not used */
+	u32 last_attempt_version;
+	u32 last_attempt_status;
 };
 
 /**
@@ -190,6 +193,50 @@ static void efi_firmware_get_lsv_from_dtb(u8 image_index,
 	}
 }
 
+/**
+ * efi_firmware_set_last_attempt - set last attempt information
+ * @state:		Pointer to fmp state
+ * @attempt_version:	Firmware version of the last attempted capsule update
+ * @attempt_status:	Result of the attempt, one of the LAST_ATTEMPT_STATUS_*
+ *			values defined in include/efi_api.h
+ *
+ * Set the last attempt version and status in the fmp_state structure.
+ */
+static void efi_firmware_set_last_attempt(struct fmp_state *state,
+					  u32 attempt_version,
+					  u32 attempt_status)
+{
+	state->last_attempt_version = attempt_version;
+	state->last_attempt_status = attempt_status;
+}
+
+/**
+ * efi_firmware_map_error_to_status - map internal errors to UEFI status codes
+ * @error:	Internal error code
+ *
+ * Map U-Boot internal error codes to UEFI-compliant last attempt status codes.
+ *
+ * Return: UEFI last attempt status code
+ */
+static u32 efi_firmware_map_error_to_status(efi_status_t error)
+{
+	switch (error) {
+	case EFI_SUCCESS:
+		return LAST_ATTEMPT_STATUS_SUCCESS;
+	case EFI_OUT_OF_RESOURCES:
+		return LAST_ATTEMPT_STATUS_ERROR_INSUFFICIENT_RESOURCES;
+	case EFI_INVALID_PARAMETER:
+		return LAST_ATTEMPT_STATUS_ERROR_INCORRECT_VERSION;
+	case EFI_SECURITY_VIOLATION:
+		return LAST_ATTEMPT_STATUS_ERROR_AUTH_ERROR;
+	case EFI_UNSUPPORTED:
+		return LAST_ATTEMPT_STATUS_ERROR_INVALID_FORMAT;
+	case EFI_DEVICE_ERROR:
+	default:
+		return LAST_ATTEMPT_STATUS_ERROR_UNSUCCESSFUL;
+	}
+}
+
 /**
  * efi_firmware_fill_version_info - fill the version information
  * @image_info:		Image information
@@ -237,8 +284,15 @@ void efi_firmware_fill_version_info(struct efi_firmware_image_descriptor *image_
 
 	ret = efi_get_variable_int(varname, &fw_array->image_type_id,
 				   NULL, &size, var_state, NULL);
-	if (ret == EFI_SUCCESS && expected_size == size)
+	if (ret == EFI_SUCCESS && expected_size == size) {
 		image_info->version = var_state[active_index].fw_version;
+		image_info->last_attempt_version = var_state[active_index].last_attempt_version;
+		image_info->last_attempt_status = var_state[active_index].last_attempt_status;
+	} else {
+		/* Default values if no previous state exists */
+		image_info->last_attempt_version = 0;
+		image_info->last_attempt_status = LAST_ATTEMPT_STATUS_SUCCESS;
+	}
 
 	free(var_state);
 }
@@ -434,6 +488,10 @@ efi_status_t efi_firmware_capsule_authenticate(const void **p_image,
  * @image_index:	image index
  *
  * Update the FmpStateXXXX variable with the firmware update state.
+ * On successful update (last_attempt_status == LAST_ATTEMPT_STATUS_SUCCESS),
+ * updates fw_version to the new version.
+ * On failed update, preserves the old fw_version.
+ * Always updates last_attempt_version and last_attempt_status.
  *
  * Return:		status code
  */
@@ -478,11 +536,19 @@ efi_status_t efi_firmware_set_fmp_state_var(struct fmp_state *state, u8 image_in
 		memset(var_state, 0, num_banks * sizeof(*var_state));
 
 	/*
-	 * Only the fw_version is set here.
+	 * Set fw_version and last attempt information.
 	 * lowest_supported_version in FmpState variable is ignored since
 	 * it can be tampered if the file based EFI variable storage is used.
+	 *
+	 * Only update fw_version if the update succeeded.
+	 * On failure, preserve the old fw_version to maintain accurate ESRT state.
 	 */
-	var_state[update_bank].fw_version = state->fw_version;
+	if (state->last_attempt_status == LAST_ATTEMPT_STATUS_SUCCESS)
+		var_state[update_bank].fw_version = state->fw_version;
+	/* else: keep existing fw_version (don't update on failure) */
+
+	var_state[update_bank].last_attempt_version = state->last_attempt_version;
+	var_state[update_bank].last_attempt_status = state->last_attempt_status;
 
 	size = num_banks * sizeof(*var_state);
 	ret = efi_set_variable_int(varname, image_type_id,
@@ -497,6 +563,28 @@ efi_status_t efi_firmware_set_fmp_state_var(struct fmp_state *state, u8 image_in
 	return ret;
 }
 
+/**
+ * efi_firmware_record_attempt - record the outcome of a capsule update attempt
+ * @state:		Pointer to fmp state
+ * @image_index:	Image index
+ * @status:		Result of the update attempt
+ *
+ * Map @status to a LAST_ATTEMPT_STATUS_* value, store it in @state together
+ * with the attempted firmware version and update the FmpStateXXXX variable.
+ *
+ * Return:		@status, so that callers can return it directly
+ */
+static efi_status_t efi_firmware_record_attempt(struct fmp_state *state,
+						u8 image_index,
+						efi_status_t status)
+{
+	efi_firmware_set_last_attempt(state, state->fw_version,
+				      efi_firmware_map_error_to_status(status));
+	efi_firmware_set_fmp_state_var(state, image_index);
+
+	return status;
+}
+
 /**
  * efi_firmware_get_fw_version - get fw_version from FMP payload header
  * @p_image:		Pointer to new image
@@ -668,27 +756,33 @@ efi_status_t EFIAPI efi_firmware_fit_set_image(
 	status = efi_firmware_verify_image(&image, &image_size, image_index,
 					   &state);
 	if (status != EFI_SUCCESS)
-		return EFI_EXIT(status);
+		return EFI_EXIT(efi_firmware_record_attempt(&state, image_index,
+							    status));
 
 	orig_dfu_env = env_get("dfu_alt_info");
 	if (orig_dfu_env) {
 		orig_dfu_env = strdup(orig_dfu_env);
 		if (!orig_dfu_env) {
 			log_err("strdup() failed!\n");
-			return EFI_EXIT(EFI_OUT_OF_RESOURCES);
+			return EFI_EXIT(efi_firmware_record_attempt(&state,
+								    image_index,
+								    EFI_OUT_OF_RESOURCES));
 		}
 	}
 	if (env_set("dfu_alt_info", update_info.dfu_string)) {
 		log_err("Unable to set env variable \"dfu_alt_info\"!\n");
 		free(orig_dfu_env);
-		return EFI_EXIT(EFI_DEVICE_ERROR);
+		return EFI_EXIT(efi_firmware_record_attempt(&state, image_index,
+							    EFI_DEVICE_ERROR));
 	}
 
 	/* Make sure the update fitImage is properly aligned to 8-bytes */
 	if (!IS_ALIGNED((uintptr_t)image, 8)) {
 		img = memalign(8, image_size);
 		if (!img)
-			return EFI_EXIT(EFI_BAD_BUFFER_SIZE);
+			return EFI_EXIT(efi_firmware_record_attempt(&state,
+								    image_index,
+								    EFI_BAD_BUFFER_SIZE));
 		memcpy(img, image, image_size);
 	} else {
 		img = (void *)image;
@@ -705,11 +799,11 @@ efi_status_t EFIAPI efi_firmware_fit_set_image(
 	free(orig_dfu_env);
 
 	if (ret)
-		return EFI_EXIT(EFI_DEVICE_ERROR);
-
-	efi_firmware_set_fmp_state_var(&state, image_index);
+		return EFI_EXIT(efi_firmware_record_attempt(&state, image_index,
+							    EFI_DEVICE_ERROR));
 
-	return EFI_EXIT(EFI_SUCCESS);
+	return EFI_EXIT(efi_firmware_record_attempt(&state, image_index,
+						    EFI_SUCCESS));
 }
 
 const struct efi_firmware_management_protocol efi_fmp_fit = {
@@ -769,7 +863,8 @@ efi_status_t EFIAPI efi_firmware_raw_set_image(
 	status = efi_firmware_verify_image(&image, &image_size, image_index,
 					   &state);
 	if (status != EFI_SUCCESS)
-		return EFI_EXIT(status);
+		return EFI_EXIT(efi_firmware_record_attempt(&state, image_index,
+							    status));
 
 	/*
 	 * "dfu_alt_info" must be set before fwu_get_dfu_alt_num(), which
@@ -780,13 +875,16 @@ efi_status_t EFIAPI efi_firmware_raw_set_image(
 		orig_dfu_env = strdup(orig_dfu_env);
 		if (!orig_dfu_env) {
 			log_err("strdup() failed!\n");
-			return EFI_EXIT(EFI_OUT_OF_RESOURCES);
+			return EFI_EXIT(efi_firmware_record_attempt(&state,
+								    image_index,
+								    EFI_OUT_OF_RESOURCES));
 		}
 	}
 	if (env_set("dfu_alt_info", update_info.dfu_string)) {
 		log_err("Unable to set env variable \"dfu_alt_info\"!\n");
 		free(orig_dfu_env);
-		return EFI_EXIT(EFI_DEVICE_ERROR);
+		return EFI_EXIT(efi_firmware_record_attempt(&state, image_index,
+							    EFI_DEVICE_ERROR));
 	}
 
 	/*
@@ -817,11 +915,11 @@ restore_dfu:
 	free(orig_dfu_env);
 
 	if (ret)
-		return EFI_EXIT(EFI_DEVICE_ERROR);
-
-	efi_firmware_set_fmp_state_var(&state, image_index);
+		return EFI_EXIT(efi_firmware_record_attempt(&state, image_index,
+							    EFI_DEVICE_ERROR));
 
-	return EFI_EXIT(EFI_SUCCESS);
+	return EFI_EXIT(efi_firmware_record_attempt(&state, image_index,
+						    EFI_SUCCESS));
 }
 
 const struct efi_firmware_management_protocol efi_fmp_raw = {

---
base-commit: 673981ba9307e7b48ff1ee7882535c1cc86cf49a
change-id: 20260811-efi-esrt-last-attempt-62a10e7807f2

Best regards,
-- 
Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>

