Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BD39606A322
	for <u-boot@archiver.kernel.org>; Sat,  5 Dec 2026 15:58:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=NtKmfh4L;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l0i0YmHm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Fpoew8Xr
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D7B7381E77;
	Sat,  5 Dec 2026 15:58:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cBwlPQZjXCWP; Sat,  5 Dec 2026 15:58:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 758B8810A6
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796486301;
	b=EhfBhraCu6iytndLksgQZCr4S83RnzhToltdYI2hWIl6vzjXGzRdMlVXYBCyVekxKg8u
	 jGOwKbnZNT62JsLZ6XUNehyth5UAL+LkTHABAe1aCku84IQV3VBictfOz0vwrLeKEKCz4
	 nqsK4C2DnoCN/pH6Ixge95gAUFfjQJww9SRolGJLyYiQa5l2hsIs5DdjLC9vSIu8ZyZ6i
	 A8rO5AgT3PemBrDnTlo9dmtuWtlVutbzWp2I4MI3nkKm+CbtCueiJQH9MQAlh0YQye/NQ
	 2tPKh04R7v4IZgQE77ZvRlov9Kh8H32BKVEH+DCjsOV/+GynOdyukfAFcQypjtaZZ2w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796486301;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=TU5eXSo0vgz8tonn+etxK/yQnM6J5luNACoSK/qOIWw=;
	b=jvWOLSZnzJsSHWilGJFkhy5Qou3iox8CkelCl6uZTS0J81AkLYw6v6gC4R0A1iLek7RX
	 jZ98w2cud8aULs30y2Zu5H1x3qtZ0kg4Go7fCMkgZgS368kCB5Sa1F0zVMyHu8l0x0+3R
	 wnij1HH6bkZhJF9fAtw9wPXFbMXFW0VegkoY93FIl6rRZLOAzSLf3MrZQbWdn+CR15LpW
	 V+6k+YGEzq4YdTT+J504ectvHc8eaNW2O06IWkQu0XbyT0FZ72aFi+zlQxHvdckf4Y8jX
	 skr2rPiejB11xidg6nU0UWVjYxhF2jNfTfSiyLggbCIqvC3mXV4L+nT2MLXDmHIPIXA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796486301;
	bh=TU5eXSo0vgz8tonn+etxK/yQnM6J5luNACoSK/qOIWw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=NtKmfh4L2Zp09SZZbE5pgQ3yVyfDHcqyVLlomRMRS167RENmNhv9bPdbdsaCU0dV1
	 M3bSjLjZ2X2MNMpTX3rP/Xk9S3VuTBTLx365PuxG54JGMfnnbPaXRnQZNMXP5nmzkk
	 lgWwcFDa941KykHdGEZrUHe5RB/l/BvMprj2RzXPm0AqOYt3ct5qh1rtqY+uHqYfks
	 UyiT1um1FRqA0lqbwb6PgnJ8AnahS41tv9NKTztkaNLEHln9ihg7OCsM7UCVnLxPv5
	 +54Z2ytwaApH5MgwVs/nYDSYAaNtbEQMTwarPP3emPqqkDpSXpCFRkTjKZbuzx/AkQ
	 Y9OAKshDxyjeQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 758B8810A6;
	Sat,  5 Dec 2026 15:58:21 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 6A25B2FF
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 11:31:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 4FFAF400AB
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 11:31:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Lh4xTOOViMH6 for <u-boot@lists.u-boot-project.org>;
 Sat,  5 Dec 2026 11:31:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 9561F400A7
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=205.220.168.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.168.131;
 helo=mx0a-0031df01.pphosted.com;
 envelope-from=balaji.selvanathan@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com
 header.a=rsa-sha256 header.s=qcppdkim1 header.b=l0i0YmHm; 
 dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=Fpoew8Xr
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 9561F400A7
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 11:31:39 +0000 (UTC)
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B596td73764043
 for <u-boot@lists.u-boot-project.org>; Sat, 5 Dec 2026 11:31:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 TU5eXSo0vgz8tonn+etxK/yQnM6J5luNACoSK/qOIWw=; b=l0i0YmHmakJ9MXcK
 QBurVAXqR7v1VcuXMdVd4SbXJixCMipYw3xD/e7CKRNkwBrOj+3Fhboa0QY7+WPX
 /VAWlXXgkOFFvMq+qykwxAKhDa/CMBCSL/6B3oFpTQsfXZk1/MDjtQOU2sslGCjx
 sc93NFgysZ8LeYU3MEAF0BJCsiapiyA/8VckubMIS2Eed7fmqB0uLdQbM7DvmdFH
 uMuFl68f/AO9PAeWmHe7vFE3T7TLporvVnuBobWEJn47qcOAHtdgG2y2G0qFLnYr
 H1GEavr/VuaD1MKIqvQz1PhBhg1IMAFbyJKtagXf6VSfV6EBK2EkhMnQiYtWc4nj
 UenvOg==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbshgrg6-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Sat, 05 Dec 2026 11:31:38 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id
 a92af1059eb24-1b5d5fad69bso2605180c88.1
 for <u-boot@lists.u-boot-project.org>; Sat, 05 Dec 2026 03:31:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796470298; x=1797075098;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=TU5eXSo0vgz8tonn+etxK/yQnM6J5luNACoSK/qOIWw=;
 b=Fpoew8XrvE3elIk1rEzaocC4VG+JMhlA6/w3Q6dP0Z0Fl06LnWap9PU/F2vI4CAO3P
 B7GoNeNFl5w6GP7FK9KaZVCtLdrWVCV2gVpp556d8IP+Rv8SlXLP9u2U1cETe+tIHIJ6
 Z7HFhRv+F55lV9MaZfrkZNngsz4S7vaSdaWP7RKSZFuMvbBOFAIYOBLppgKzsvhJeZwo
 iKwCZdvdw27Jm6mOEu1JTuxlB7bnebSKb4XI7shOPmfmZmesX2cTSWoRphIIjrDKkA9S
 hfd/LOPpDm9zRfR/XJ6CcBhfLoWQy2SPfGEzDdvfgp5eol4U+NmbBf9WxSKTSR/fvKNb
 Jv7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796470298; x=1797075098;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=TU5eXSo0vgz8tonn+etxK/yQnM6J5luNACoSK/qOIWw=;
 b=zdOF8M7N/o8bREPFaLK/IuPpZgitUMvfp4lSpydYNwJ73LYP5A4dMvtVQHKsDR430R
 6h26VLlxq1DrO3HzHolG9lfWAgbNcI7j2lsgnOyNUqTt7f/lItRUZTH39Z0J7HLNDt+c
 Zcj1E3+vIjS/FgjIoC6JgqMA5jvwjGf6O2VSufpFrFE4t1KPDbcDyLp5hh5u+mc+JXLN
 lmjowsFE3pS6tf8ERqQq14Iw+O5hYpUrmeMTeAcsSULGIZRbljn0sQwe2mUV0uC/ET1p
 8Y6ZAlUzF3ur63Fvx4R+IHYR6nQ0lLaipi3LbbXCgJPYhK7vGSAe7sTeUxFjWYPENKnM
 Rqew==
X-Gm-Message-State: APuU4Z+3zo3V7ToUktO7GX962JYG3tf+74SZPHtWLQv7jnEjebtHhQnr
 K912Z3JGVvBk2ZFumOKu66XFYKufPBxTq0Vx3fXRDSxJJSzCl+49cfwtV3LOtwdjIwQJ6JeHm9L
 c2Zcr4VJSIVdacqSSAxq81hoHsnlgrtzThzuIivn/SYShVkYASpjMhJVIsI3AsdZWfrbhDuE=
X-Gm-Gg: AZFdTZd7pgQdmgsUVSHJY4c00/aCZ8KD1B+fdREDFOr2PHac+rUkchXW4xUxMm13U4B
 gL5VFoyl40Vu6EEChiYf7ytafPcyjm+UaRsm30TxbKRCDNSZE9jn2axRfmEuL9Sc3pmDS5NigI+
 aObj2yXwT8DNFB0IIlFCqa2rcEf8CCYLWIkL+tzQ7gSV+t9LdpWQ4A2n13Tut970N1GXd0jUkMg
 y8iZaNvh33sU0/ogZ9QZLg9CeQB7g4/3tBXTpRb0XnbBmsd1zkai82COs9PI9ZD6JUXCbu9OqMQ
 ZMk0xq/b1alg2kIAzDpvXjNgV6vSP6Uh0VkbeOY2I0jqiKUtJNc9PKd9RN3qO7LMkANWFXiEgGA
 6zu7CIGSh0Ly0NwPwAkdn+dK2mhB8ra8kJ+M3P05bjVxQeEuwMJF1j6Njzgjw8EwPR80OxG7CNC
 OaJNVCfRfNoFNj5GAJWOP4iNB/FWO+jZCR0OBNgQ6jOVW9s7X5z7z6AVPG6+95gsKpIPRKEmM6U
 GwFpg==
X-Received: by 2002:a05:7022:b153:10b0:1b2:558a:d781 with SMTP id
 a92af1059eb24-1b5d70644a6mr4268814c88.5.1796470297626; 
 Sat, 05 Dec 2026 03:31:37 -0800 (PST)
X-Received: by 2002:a05:7022:b153:10b0:1b2:558a:d781 with SMTP id
 a92af1059eb24-1b5d70644a6mr4268764c88.5.1796470297019; 
 Sat, 05 Dec 2026 03:31:37 -0800 (PST)
Received: from hu-bselvana-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5d6480265sm16224179c88.14.2026.12.05.03.31.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 03:31:36 -0800 (PST)
From: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
Date: Sat, 05 Dec 2026 17:00:39 +0530
Subject: [PATCH v5 5/6] part: introduce SPL_PARTITION_GET_INFO and select
 it from consumers
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261205-spl_ufs-v5-5-307188d68995@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796470239; l=4695;
 i=balaji.selvanathan@oss.qualcomm.com; s=20260213; h=from:subject:message-id; 
 bh=PRKhKQEO1T44c9JaO+L8KKfdyH5Nq63ZREHRdonQeMU=;
 b=TgoQll/cE0NDD2RQd12+FuNT7l9h9vg01/P4d7kYmKVKRNCCN26MvFAo3FLcl+t/KM1BXKO3J
 EhumTJleSpXCS9/YP8CSvFhHSU0sEFREn0ixtVf6upBQkheVFt8NwBW
X-Developer-Key: i=balaji.selvanathan@oss.qualcomm.com; a=ed25519;
 pk=CDpYiUU3SH7KGEtsBvY2tBGPiWfMxqWJF0p2LftOfnc=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDA0NSBTYWx0ZWRfX5oGiY9DeBjDW
 foU3c9pg+p2OrAwtqfInC6ebTynanWyKfPPjcxNdN4Yhu3KX8wxCjJLW0d2Bln5H+4IWOuF3PSx
 D+dnVdmjtCD0ppV2MJze6MleUyTWRMo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDA0NSBTYWx0ZWRfX06kv8TqAdh9f
 9lF8+uqzQdtWYDVMku9Hg6gGAzSA3WMgIAp3xnIow0cromzFs56pystcW3GdajEvJp6GXaNSofj
 J330J8uNt4ypkOi9KSCq3LHlMhdIoYkGbZfYA5DkdkmtFh8w2TcObCLGEuq0mogyMeeLK41So3z
 NHaJ9gRu3KBwQlrK/BzaHkygPgQQlvtQMXWgeH26zmFR9YRXjvGfIgBKBjYGQPxp/+Yc/3nPW0c
 TfHYmdcOqOOHKo/LbthK4KZhbxWAwOSS6oiSloK3is6Gj6k530zQYx5Z1WbDiboWOM+8utURB67
 muNUz17Q0tr93d/7ICAO40g1GPYO32GFUYDe4VeLFVHMb8uCsMN2yT0h0Trc4yjQP+ADnT4zoLB
 9BWfhR9BxqwW7k/vBfO+n1wsOjCimBMfSWnq0b2xRX9eIQobmodE0VxGyNZnnx3Nth1KBdreKNg
 M0uN4u10KaTrwDRvw8g==
X-Authority-Analysis: v=2.4 cv=ONiyTiaB c=1 sm=1 tr=0 ts=6b13f61a cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=0qWeDD525EdcUZiRWVUA:9 a=QEXdDO2ut3YA:10
 a=vBUdepa8ALXHeOFLBtFW:22
X-Proofpoint-ORIG-GUID: Pk478fqhEuk27Ji93kn8c5RgBFeplrpt
X-Proofpoint-GUID: Pk478fqhEuk27Ji93kn8c5RgBFeplrpt
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 lowpriorityscore=0 phishscore=0
 impostorscore=0 adultscore=0 clxscore=1015 bulkscore=0 malwarescore=0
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

part_get_info_ptr() in include/part.h resolves the .get_info partition
driver hook to a real function or NULL in SPL, depending on a list of
defined() checks for the SPL features that need partition lookups.

Add an SPL_PARTITION_GET_INFO bool symbol in disk/Kconfig and have each
consumer (EXT4, FAT, SquashFS, MMC raw-mode partition, partition type
and board-selected partition, and UFS raw-mode partition) select it.
Replace the list of checks in part.h with a single check on
CONFIG_SPL_PARTITION_GET_INFO, so a new SPL boot method only needs to
select the symbol to get partition lookup support.

Signed-off-by: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
---
Changes in v5:
- Also select SPL_PARTITION_GET_INFO from
  SYS_MMCSD_RAW_MODE_U_BOOT_USE_PARTITION_DYNAMIC

Changes in v4:
- Replace the ad-hoc part.h OR-chain check with a proper
  SPL_PARTITION_GET_INFO Kconfig symbol selected by consumers
- Drop Varadarajan's Reviewed-by as the approach changed
---
 common/spl/Kconfig | 7 +++++++
 disk/Kconfig       | 8 ++++++++
 include/part.h     | 4 +---
 3 files changed, 16 insertions(+), 3 deletions(-)

diff --git a/common/spl/Kconfig b/common/spl/Kconfig
index a32c5fd11e6..197a8ac5567 100644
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
 	bool "UFS raw mode: by partition"
 	select SPL_LIBDISK_SUPPORT
+	select SPL_PARTITION_GET_INFO
 	help
 	  Use a partition for loading U-Boot when using UFS in raw mode.
 	  You can specify either a partition name or partition number.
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

