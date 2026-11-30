Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E877606A320
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 17:00:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=VORd80l0;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QgImDOS0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DFVJf5Wj
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id EFEB3405FF;
	Mon, 30 Nov 2026 17:00:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id A6t-3Vab40kO; Mon, 30 Nov 2026 17:00:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B6F7B405F6
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796058003;
	b=VfX6Vt2HcTdt+WgQAT5BjKdXn/ysqGbxutGBfisDrPxfmHaz0iASJMc0BJ29+nc/RIqT
	 Ej7SZjDpAuCHMo6729w2b1Z8LBkjGcIdDzkPCNYdfNJ3AAPuhTeTNtB8Qk92RCnRlgn1q
	 0Tfnw9sQRVI2sRYzpHo7jOanDHb5QrLG+21u0Hf05smrbfiwo4iXHFuNCE3xts3iXeqwF
	 wHV7cQ6GhJLhvwilr/FGffZQrXm5MOHEg4TBnvqB1rP/9z/0E4372N4q4PQf81ytie20M
	 3LN+hed56cmJi+67aBb2MOBp/XgbKo/TL7Dk8Pad47q0G5khkLrvJjZ5ZU9qJ60u9LQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796058003;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=F47aVkde139N7fUT5q++OL+kZa5pSSEcD6QvAvQraEA=;
	b=OK4I70OdmzBnno8jGHabvrJyVK1hFYzuxhKPuwl8suYS+ikPpGNK4cpYPKoIbKQan3J8
	 IL5ihd63jmVWJPYcTzpz4skCKx5AzVo3j6UkrYi6c7tRRXaYJMmhbpEvMcblaxCEfEEel
	 dzUp347+BMsedgnTPfVUoxrt8HlXAjij24yH9Jbr0apw6+Dmg7D9geTIAYK8osfG3SXrD
	 YRwCPiDHvrL3hp9yAfkO0qz8ImBhaT/UKxHYBDo2QAuW7jvoUjEp3+TX8oMnTd+LhCSkX
	 v3duWW06JiHm9Y2px+NT7BkYvzelu3S6o+k2/0IcqBhGh0zVOpL14UBC5Gu36rFXjmg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796058003;
	bh=F47aVkde139N7fUT5q++OL+kZa5pSSEcD6QvAvQraEA=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=VORd80l0XinrP3m3iiYd6B7PaEfX8A2htcwA7P5+yhjyozcgLd8oiUafGPquE2Cql
	 /uhk/oo4gGgnuJkcTcD7anAW5k3pa6BrOlgkfMddu28cG8PcOUOxpRBUW6m+aUQY3p
	 KSSEloP+tJ4HS4BzoxUN8FjCAgx1hsiOlX4w1YXBFvLs2sWb949XBvxPgJnFsXV9Hk
	 tcH5BajGPLlcNOATSZYXDND2gfsBNLBzevQbTQDaqgmrV8s8ua5N+WhKUPXP5tmdLN
	 Q/Cesu17dr8Gn0HrUiWT+3zKeLj7vH4w0P5YfRy0QjaVbeKIxmh46cjjZxwOMwpDhK
	 pDrBgyE28Bh3w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id B6F7B405F6;
	Mon, 30 Nov 2026 17:00:03 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id A337549D
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 17:00:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 88D2A80DD8
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 17:00:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Dtdsc33WLuH3 for <u-boot@lists.u-boot-project.org>;
 Mon, 30 Nov 2026 17:00:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7715580DE1
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=205.220.168.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.168.131;
 helo=mx0a-0031df01.pphosted.com;
 envelope-from=balaji.selvanathan@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com
 header.a=rsa-sha256 header.s=qcppdkim1 header.b=QgImDOS0; 
 dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=DFVJf5Wj
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 7715580DE1
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 16:59:58 +0000 (UTC)
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AUFjuhv1406633
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 16:59:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=F47aVkde139N7fUT5q++OL
 +kZa5pSSEcD6QvAvQraEA=; b=QgImDOS0cHgWb1AneNHGh9gGDZ33QglwplIldr
 Y6e6lUmQlI9Le10NGnMXn9KILrIOquEuD4QBo/KfHUFORbo1Fpg/KEAQrRXS18Jw
 95a12bCbJPX13mdBgyVyztztAn9HFap/pi9Bp/PvrysMdpWoSv7gEiCgtNq79556
 mxJBliQFOgt3NQINhNkrY3kTQCz6xaGkDsTCwF/EPBBQklIpmF3E9bmC77CKgMAC
 EmnPYulFoEQ8Y4Txp7im2VSjhMNT4pkY27EwmF0BHcYS6tGzFvDbBN+JK0skqixP
 PXv5nR8R690Q5ee/5QFq2x2BnIUNArZ7cF447xBwIPzcDedA==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94jrjb91-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 16:59:58 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id
 a92af1059eb24-1b56c696405so1918009c88.1
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 08:59:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796057997; x=1796662797;
 darn=lists.u-boot-project.org; 
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=F47aVkde139N7fUT5q++OL+kZa5pSSEcD6QvAvQraEA=;
 b=DFVJf5WjNkM21OtdzsGCF4Sxaaqh+XvdlVJv9ldmKOK0w59zlXs4AFEqKE9tofUmTz
 mszcx+WOyVvouN1tTAbZJuun5eTbYr/6h4fjBQ5BJBl5gi11vHn4Vuzb3oZCGaB6dzdZ
 2kD/cEoi12ICTYawBYEgiQ8JvhYX+Jeqbz4stDvZE+UMpvlrNr62eP2oNx2xuJbZERud
 NezcYDsOmkbjoLTWcdzTKFzHT7LDSYQIJFIvVthMhlNnTAobJukQG2vbGaiTQj4hLKhc
 lBMX8E8pNh7CzvtoGhjareTAMuUI0DIxzVWT2PgX3qEu15WlvZHSNmzZalxzk8Z2CJLC
 gZsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796057997; x=1796662797;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=F47aVkde139N7fUT5q++OL+kZa5pSSEcD6QvAvQraEA=;
 b=aw3Bc4x2y1eaEZrsHTXLNmgpROyaU/T/iK4p6K9YrODAPiDh5INp/GSzM2o425wjKw
 +P1GKZyk8PrNfzsHKdfm1nxmUJZHVXeLq36fjbk/jUdIfXL+SOhwCnqvi/HKujtGbv48
 D4oLGDoHKlSo9oO206gLavlmv8pd/3dm0L5JLqC/Qcefip15pUzO34x13EpvQZ0ALkYF
 xseaFURay8389TWeHbcTxXZogcg0lH4DhWKpO7uDQwa5wOfantCCHYkTKfNQg9vF8dT3
 UwDtyiLtsxKre2awcf3uwL6eggabH5UgaOBADBiVrlSfdog05BEpbM043CaY2mWG3yeI
 2Fug==
X-Gm-Message-State: APuU4Z8OEWpsxwOCvdzIohux5ToWKSLVykRrSzD3m5lpgSDlIHSpRn93
 XE3T83CP/1iAvkoo7bol6YaDXp9KCZf4qt8/38IIH5uQHNK2y26iAdcBTaEENzZIZ73P/Xd/Ktz
 KRfNwHdZZywEEgaGe78nhKVR/rqOYwL2B4HOYYKcoQ9T7KWXiRC1hev0o2sThTL5e6z9bg1s=
X-Gm-Gg: AZFdTZfi6JcUnoNqFwY7rBdj3UeAhgoR8WTEU2PHMq++YFbfpzIXX9BF6xRXTnywtmU
 NVrG0f/CHanlRTWwV/SrGEv4pdkNuXzCWEJWOmyrA3jk9RXF5Nbx1Dy32y1d1GirWWIVkbh1lri
 MVJB/tz1jHBHKbiSVu8JNetkjK0W9DwsCLO4MvfMM7tyAVDZQfb879JcsNO3dq6BAE0zzvCt0+1
 MxFaJjd/oj5+YCqdMAEOsTEtep1pwe0Zjy78vfNW2NnpAMJIy+KP7d6a75gqhEs72FhAaYc7zXn
 pRNNGG7RWwzkwL+fJGngvCvWO+9+wduJiLQfh//wBtbQ0lfLhZFwWgbO32GVeEVsl6Cdl9eKfAj
 r+vOWFNwKY5fXIibgIXYgWXmUqfNUIPbN4ch3eoz1FiHY6KAx1melYj9tKEFd3gKUQ8TXnOce2D
 TGUSaY+eS6xI7KH5bOPlCAZyncIqm8g0cqZxxUKLOWfnH4EsB53J0xplU0r2pO9XgXGMUojqxwc
 LAQ
X-Received: by 2002:a05:7022:283:20b0:1b5:87bb:e4c3 with SMTP id
 a92af1059eb24-1b587bbe620mr16163278c88.9.1796057997163; 
 Mon, 30 Nov 2026 08:59:57 -0800 (PST)
X-Received: by 2002:a05:7022:283:20b0:1b5:87bb:e4c3 with SMTP id
 a92af1059eb24-1b587bbe620mr16163256c88.9.1796057996463; 
 Mon, 30 Nov 2026 08:59:56 -0800 (PST)
Received: from hu-bselvana-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b556829d31sm128939534c88.9.2026.11.30.08.59.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 08:59:55 -0800 (PST)
From: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
Subject: [PATCH v11 0/7] arm: snapdragon: Add snagboot support for Lemans-EVK
Date: Mon, 30 Nov 2026 22:29:41 +0530
Message-Id: <20261130-snagboot-v11-0-913401c07698@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAH6rDWsC/3WR3WrDMAxGX6X4einyv13G2HuMXci23AbWZo3Ts
 FH67nPasga23BgkfA6SvjMr1LdU2GZ1Zj2NbWm7Qy04f1qxuMPDlpo21QYTIAxYyZtywG3ouqF
 R5LMxGYQWidXvnz3l9uvqenuv9a4tQ9d/X9Wjnro3iQP5kIy6gQaAstJKeKnotStlfTzhR+z2+
 3V92OQazRJvKk8uZIsmR0C1wNtfngOf87byOQpvUAonDS7wbs6rGe8qbyNSdkYbEewC72e8mB1
 x9JXnLpIkJbkUsMBzeAjqBDMBh+kCViYdM6Xg/tvgcounp+OpJjzcMmJ7KgWvAW9Wz/fTmiZjG
 e7mKo4YbDKKtBfhj/hlij1goWbqtMNmpSBgrowMhKA5pyC90AlFhpwiT9lb7UimOtLlB0Q4RzF
 8AgAA
X-Change-ID: 20260731-snagboot-4e9f66f0252d
To: u-boot@lists.u-boot-project.org, Sumit Garg <sumit.garg@kernel.org>,
 u-boot-qcom@groups.io
Cc: Rayagonda Kokatanur <rayagonda.kokatanur@broadcom.com>,
 Tom Rini <trini@konsulko.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Casey Connolly <casey.connolly@linaro.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Johan Jonker <jbx6244@gmail.com>,
 Tien Fong Chee <tien.fong.chee@altera.com>,
 Michael Srba <Michael.Srba@seznam.cz>,
 Sumit Garg <sumit.garg@oss.qualcomm.com>,
 Aswin Murugan <aswin.murugan@oss.qualcomm.com>,
 Simon Glass <sjg@chromium.org>,
 Hongyang Zhao <hongyang.zhao@thundersoft.com>,
 Linus Walleij <linusw@kernel.org>,
 Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>,
 Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796057990; l=7056;
 i=balaji.selvanathan@oss.qualcomm.com; s=20260213; h=from:subject:message-id; 
 bh=yczHjBIl7cp0LH9Jmc+aVZxWSgzomxxhj6NooQyj9Oo=;
 b=7LCIUhZyWn7gWON6zgr3rGEfCrDkKjsINYvXQdkZoc8iQ+qZIEkN3/26fXQu2O+Nnmt6mVLzA
 uvDE3zP/LWECw2Sl3eMH3xH0Ha/X4ANl/c6Nh1oJkxEWtKTuJIJjdqv
X-Developer-Key: i=balaji.selvanathan@oss.qualcomm.com; a=ed25519;
 pk=CDpYiUU3SH7KGEtsBvY2tBGPiWfMxqWJF0p2LftOfnc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2NyBTYWx0ZWRfX1tUlkiwR6r7n
 pKTq6VPxbVu3y05g+TEOaI5dj35Zd3G0gGoojK7zZdisTUSg+b+QNxpWIEH5uu0YYi33pDcwwN5
 4jjZZNIjXD2aggsMWWZe+9kNvcsIN+OIy423AC57nVKqpakXw2VP/z1jpoFFpeHRAuV3d6Y+rul
 qj/pEeeL9ldJ0dUYgxT4BlRgVeDv9OEWDBadDJ5PzEi1kEbYAGeVvMOembeU1cfcKB2WD/MgFxH
 V/9Z0RrB6IVbzQhK0ZPauNTH0BauvPfvoMS72njpOlBEwCmcqUZNkGijsdyVFITDIe7lO8ICTnO
 eCg7LKyxWSTMYjmQBm+tGXKJTn2FJH1xLv76f5s/ALtRZYxaGx0toNqHWL5DKOU9Brja0Ywrm/8
 N+pJM2JdhVZ0+S2HNqIAwfy/DMA3nms5rB34tLjDz2yBvtMbGc+cD5JGmRpBuTnQBBvg3tU3J02
 wQkmVTlEjsIu4BEtYKA==
X-Proofpoint-ORIG-GUID: LtXmXayfu_KpeoLPbndwEsKc55c7Mke3
X-Proofpoint-GUID: LtXmXayfu_KpeoLPbndwEsKc55c7Mke3
X-Authority-Analysis: v=2.4 cv=NepzRGD4 c=1 sm=1 tr=0 ts=6b0dab8e cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=NEAV23lmAAAA:8 a=D3gdSb3EAAAA:20 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=gu6fZOg2AAAA:8 a=x-ppSYJSDJp33hpNbQMA:9 a=QEXdDO2ut3YA:10
 a=vBUdepa8ALXHeOFLBtFW:22 a=2RSlZUUhi9gRBrsHwhhZ:22 a=bA3UWDv6hWIuX7UZL3qL:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2NyBTYWx0ZWRfXwIClV5ANjhuu
 EaitQtGRD9Spzs69EqnKnyzzEb6r4rtfLM0NW8MYWdhsKBFNvZxkbW2B6yNLm1zyxyYAColjBW8
 wtHUjWruSHKX1AJubnILhTH9Gr9HjbQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0
 priorityscore=1501 suspectscore=0 clxscore=1015 adultscore=0 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300067
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-23.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds support for running U-Boot in snagboot mode on
Qualcomm Snapdragon platforms, targeting the Lemans-EVK board.

Snagboot (https://github.com/bootlin/snagboot) is a recovery and
reflashing tool that works through the SoC boot ROM. On Qualcomm
SoCs, snagrecover loads XBL over Sahara in EDL mode to initialise
DDR and then loads U-Boot into DDR, where it enters fastboot so
that snagflash can write the images. Support for the Lemans-EVK
(IQ9075) is in the snagboot tree, see the Qualcomm IQ9075 sections of
https://github.com/bootlin/snagboot/blob/main/docs/snagrecover.md
See also the doc/board/qualcomm/snagboot.rst added in patch 7 for
usage and build steps.

XBL leaves the MMU enabled and does not set up PSCI firmware or
Command DB in this flow, so the series adds a QCOM_SNAGBOOT_MODE
option, an early MMU disable, and a defconfig and config fragment
for Lemans-EVK.

Tested on Lemans-EVK board.

This series depends on "Enable fastboot support for IPQ9574 based
boards", which adds the QMP USB PHY driver (PHY_QCOM_QMP_USB) that
the Lemans-EVK snagboot defconfig now enables for SuperSpeed USB:
https://lore.kernel.org/u-boot/20260806-fastboot-v1-0-cab7d64e592b@oss.qualcomm.com/

Signed-off-by: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
---
Changes in v11:
- Rebased on top of latest main branch
- Disable EFI capsule update in qcom-snagboot.config, snagboot mode
  only enters fastboot for factory flashing
- Enable PHY_QCOM_QMP_USB in qcom_lemans_snagboot_defconfig for
  SuperSpeed USB, this adds a dependency on the IPQ9574 fastboot
  series which introduces the driver
- Link to v10: https://lore.kernel.org/r/20261101-snagboot-v10-0-e73d5cfedb8a@oss.qualcomm.com

Changes in v10:
- Drop the CONFIG_ARM_SMCCC guards patch, SYSRESET_PSCI is already
  off in snagboot mode so the PSCI functions are not built
- Depend on ENV_IS_DEFAULT instead of selecting ENV_IS_NOWHERE
- Drop depends on !ENV_IS_IN_SCSI, !PSCI_RESET,
  !SAVE_PREV_BL_INITRAMFS_START_ADDR, COUNTER_FREQUENCY != 0 and
  TEXT_BASE != 0
- Replace the cmd-db.c change with a patch that lets QCOM_RPMH build
  without QCOM_COMMAND_DB, and disable QCOM_COMMAND_DB in the snagboot
  config fragment
- Fix the title underline in the snagboot doc
- Shorten the cover letter and link to the snagrecover IQ9075 docs
- Link to v9: https://lore.kernel.org/r/20261021-snagboot-v9-0-18ce3e431320@oss.qualcomm.com

Changes in v9:
- Drop the assumption that snagboot mode needs IOMMU disabled:
  QCOM_SNAGBOOT_MODE no longer depends on !IOMMU and
  qcom-snagboot.config no longer sets CONFIG_IOMMU=n
- Link to v8: https://lore.kernel.org/r/20261014-snagboot-v8-0-7caef86562b7@oss.qualcomm.com

Changes in v8:
- Make changes in documentation
- Link to v7: https://lore.kernel.org/r/20261013-snagboot-v7-0-fc296a32836a@oss.qualcomm.com

Changes in v7:
- Rebased on top of latest main branch
- Link to v6: https://lore.kernel.org/r/20260803-snagboot-v6-0-e8bf7a6fc0a4@oss.qualcomm.com

Changes in v6:
- Forget to send summary in v5 cover letter, no other changes
  in v6
- Link to v5: https://marc.info/?l=u-boot&m=178577208345353&w=2

Changes in v5:
- Make QCOM_BOOT0_SNAGBOOT_MODE as hidden config dependent on
  QCOM_SNAGBOOT_MODE
- Disable C (Dcache) bit of SCTLR_EL3 register during MMU disable
- Remove now unused QCOM_COMMAND_DB_OPTIONAL Kconfig definition
- Disable unnecessar I2C configs (for Snagboot) in Qcom Snagboot
  config fragment
- Add build steps for compiling U-Boot for Snagboot mode in
  Qcom Snagboot doc
- Link to v4: https://lore.kernel.org/u-boot/20260619-snagboot-v4-0-385497442db2@oss.qualcomm.com/

Changes in v4:
- Renamed QCOM_SNAGBOOT_SUPPORT to QCOM_SNAGBOOT_MODE
- Make SYSRESET_PSCI dependent on QCOM_SNAGBOOT_MODE
- Place Snagboot related configs in seperate config fragment
  called configs/qcom-snagboot.config
- Include above config fragment in
  configs/qcom_lemans_snagboot_defconfig
- Removed Lemans EVK override dtsi: arch/arm/dts/lemans-evk-u-boot.dtsi
- Removed QCOM_COMMAND_DB_OPTIONAL as now we use
  CONFIG_QCOM_SNAGBOOT_MODE
- Added documentation on U-Boot for Snagboot
- Link to v3: https://lore.kernel.org/u-boot/20260616-sngboot-v3-0-6fb0dee8125c@oss.qualcomm.com/

Changes in v3:
- Brought the MMU disable logic under CONFIG_QCOM_SNAGBOOT_SUPPORT
  ifdef condition
- Moved the MMU disable codes to a new seperate file
- Used "if (IS_ENABLED(CONFIG_QCOM_COMMAND_DB_OPTIONAL))" instead
  of #ifdef
- Removed enabling QCOM_COMMAND_DB_OPTIONAL, ENABLE_ARM_SOC_BOOT0_HOOK
  and SKIP_RELOCATE as they are now automatically enabled by
  QCOM_SNAGBOOT_SUPPORT selection
- Removed updating MAINTAINERS as the defconfig file is picked up by
  the "N: qcom" line
- Link to v2: https://lore.kernel.org/u-boot/20260608-snagboot-v2-0-036bb0343bf7@oss.qualcomm.com/

Changes in v2:
- Changed SYSRESET_PSCI from 'select' to 'imply'
- Guard show_psci_version() and qcom_psci_fixup() with CONFIG_ARM_SMCCC
- Disables the MMU and invalidates TLBs at the earliest entry point
- Add qcom_lemans_snagboot_defconfig for Lemans-EVK
- Link to v1: https://lore.kernel.org/u-boot/20260409-cmddb-v1-1-b10549b34133@oss.qualcomm.com/

---
Balaji Selvanathan (7):
      arm: snapdragon: Make SYSRESET_PSCI optional
      arm: snapdragon: Disable MMU early before U-Boot reset vector
      arm: snapdragon: Add CONFIG_QCOM_SNAGBOOT_MODE option
      soc: qcom: Allow RPMh to be built without Command DB
      arch: arm: dts: remove Lemans EVK override DTS
      configs: add qcom_lemans_snagboot_defconfig for Lemans-EVK
      doc: qualcomm: Add snagboot mode documentation

 arch/arm/Kconfig                                   |  2 +-
 arch/arm/dts/lemans-evk-u-boot.dtsi                | 19 -----
 arch/arm/mach-snapdragon/Kconfig                   | 14 ++++
 arch/arm/mach-snapdragon/include/mach/boot0.h      |  2 +
 .../mach-snapdragon/include/mach/snagboot_boot0.h  | 27 +++++++
 configs/qcom-snagboot.config                       | 27 +++++++
 configs/qcom_lemans_snagboot_defconfig             |  9 +++
 doc/board/qualcomm/index.rst                       |  1 +
 doc/board/qualcomm/snagboot.rst                    | 84 ++++++++++++++++++++++
 drivers/soc/qcom/Kconfig                           |  1 -
 include/soc/qcom/cmd-db.h                          |  7 ++
 11 files changed, 172 insertions(+), 21 deletions(-)
---
base-commit: 40bafcab3bea0511eb3925da2f0fdc1df9758e3d
change-id: 20260731-snagboot-4e9f66f0252d
prerequisite-message-id: <20260806-fastboot-v1-0-cab7d64e592b@oss.qualcomm.com>
prerequisite-patch-id: 5abb658fba7478a852a6f46dc180064eb0c85a5b
prerequisite-patch-id: 0b1e9804fa5beea5920d62390f53d25fcb10f8d4
prerequisite-patch-id: 5a454e14e453e96d639ef31f8efdbe38d606fa17
prerequisite-patch-id: 2f882e3885b8406b5fd2c166e8a59e2eb71b850e
prerequisite-patch-id: 4f6f3239a10ceaa38f6ee8abf2486deac47f32a5

Best regards,
-- 
Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>

