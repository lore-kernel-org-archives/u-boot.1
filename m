Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 896A1606A335
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 16:53:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=RpiZYT5d;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I020NFJa;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Gr4HXTqy
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4A3F160B53;
	Thu, 10 Dec 2026 16:53:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id h06MATjlHUH0; Thu, 10 Dec 2026 16:53:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B978D60B60
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796921608;
	b=qISd2e0bKJEtGq3aobTmbdads9L+NwpupyHLrO6RUHvM+BfhMyW/dkA54xefjP2tTU2i
	 7m2PgUWJqpdEgPbUModIddHw1suYTwsCeBoUG0Vhz23ZOX089evbQ/QOw+XQefD6ljL3j
	 mQ3M3AcE93ETVbu+Hfewzi3LigkVpQ+UTuIBet3DcCcx2a4YM8UTZeoGLTk//mFnUNsfu
	 iDRed1JLZPU5aVFXbKp+qUM/z1ImY9LmshB7xXJsfXhHHFmmypuok+AeUD/yd/Qw4z6io
	 U2ujRt4tV4BaEU3WZx3X4Apcsi3ImajuyuNakezKuFGy/IrFRMaVQ86zOqmSvnPFfOA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796921608;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=JQyStQ3oVYSOplIAfA5z9JTJ4rNQPKZ5khrqpQK4Mik=;
	b=h3kRUGvM1uBiuS505htjV4O9RPkmybc5Cgh3YD4YQ6ubWmYmafhMfCHM1CjU/kaCPvv2
	 piL/XREgLpBnkzvnc13+Eto/MK1yFY9nXxRJiLkJPg5TP0HAYV5P7zK7A/4O/biv3pTJG
	 9rchLx9vFzrRDZO/diQ15MHfsCwzJLryzgaw+smMYenY9iVzKOkGePlGdVYuw0PF68Ctl
	 Osb0Oi/6xQkHizqdjnI/SQBi2eALZUyKwhfHUa1uJzYy3ItS9b+jfXqvjn9olbJoHuX7E
	 bgStA2l2A12DTtVNH+yAt0UQHz0TQ90RDzkT4HxUOCcD3JwrBMT26F10Ev0aHq87Hkw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796921608;
	bh=JQyStQ3oVYSOplIAfA5z9JTJ4rNQPKZ5khrqpQK4Mik=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=RpiZYT5ddFdIeBkJponTnJ9vNa5YyuHc9XwQ6CmpqzcqK7V/S+z5CxkeXZgyeKR38
	 YyeDKu8sMq9eJjCnWwRDi+ZgbkY2gOO6gbVpIG8ld/zhDowAcGznL1z4NmGMMtKvmT
	 fHg5/PE51cmPFCMXw5BqMDmRBy5ErYAH98kyLAxQVhlxkdD9c9VD1Qe2r6jLExN1MF
	 9bcf5PNzdLIVzDaEM2UtpENf1aANlvKTsnSR2BnpyIevcmSOD+pD3g6XQPZfR8j56c
	 mS3D/dbZllgW+QD6ES0g6xMPy5CvBxKfA3Dfr1NqHlGAoa7Ud+R6SbONNsPkdkfQJt
	 A6HA4BrUP9QXA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B978D60B60;
	Thu, 10 Dec 2026 16:53:27 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 392BF2FF
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 14:42:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 1EBF4400E4
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 14:42:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Re4EJckxmCao for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 14:42:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 4C08E40071
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=205.220.180.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.180.131;
 helo=mx0b-0031df01.pphosted.com;
 envelope-from=bhaskar.valaboju@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com
 header.a=rsa-sha256 header.s=qcppdkim1 header.b=I020NFJa; 
 dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=Gr4HXTqy
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 4C08E40071
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 14:42:52 +0000 (UTC)
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BAEWZmm3227372
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 14:42:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 JQyStQ3oVYSOplIAfA5z9JTJ4rNQPKZ5khrqpQK4Mik=; b=I020NFJaLH4cANDP
 46YESEScZSxoy27OY/qCZ3ikAblGmVQym2lNQQsKRefXzBSRds4FOUDeZV6FT02s
 7S7L4E8uHCSzv6Vr7YWb0Nz5cHiyggAqUJYQafU3zwuHg2uUbKf7ApZXHrlSakMH
 j5I5nZBN3Ndx60hg97eA3fa3dJ/SPQepXNXMaSKcZOjhzkQxGqe7XDPr/xcIf5Vz
 zVfUT2moVBWkW89rmznRxGjeE4e017Se3tfCO/y3L9BkD3U/I0jICr1xw+YTaM1W
 F+XHWrRxYXNrIAe79Dq5qUlIWZWl7uXbrPGczcqH7Nl5jOCoG3+o0h6JYrS8GOb+
 71Qz9Q==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com
 [74.125.82.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfwxg81g9-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 14:42:51 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id
 5a478bee46e88-386a603517dso344300eec.0
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 06:42:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796913771; x=1797518571;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=JQyStQ3oVYSOplIAfA5z9JTJ4rNQPKZ5khrqpQK4Mik=;
 b=Gr4HXTqyoYMIXZg/irluq4N3EjdUntwd5YjNjgN5pVio+HtyD3yjG2HBq+yIGZHA8O
 tKGRGqo8U0EfKC3aBimCrUU8qPm3NCd6xplwW07/kGUY7fBiLIw/U12F6ebZf+gnFluZ
 RixVlNyNi3wc9YofBKfHJCxAXrxWnk1Hh2LQRLkOACOAh1piAzKjEewtfk9YL7ANmOm0
 BzsDKRltmfef1mjnI7nyiU+cyoRGP0tOgS7/PNIvDyq1XWeMiNakycJYADNSozTcZIA9
 NO8i61OC6HcK0D62uECh+1LSQ0NiF2HgAZwHBMUo5yFcvBYAToj0HvCG1JPejZUcifSi
 4XJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796913771; x=1797518571;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=JQyStQ3oVYSOplIAfA5z9JTJ4rNQPKZ5khrqpQK4Mik=;
 b=kEunKWbzfuTkvsvdEzW4zhxIGyCJZM0EXbC5dpKWZAJJH5flxYIp1BMyKWDdUxy4CU
 mmH9R/6rJpSmJTkqkbKZHoFSTvfspCkj0KuU64l3UDqwnU513Ci1xxh0Q/EMomZK7aPd
 qoWMNyijp/EtkUsakH3ALxXb320Frrs42yFUSTKl5vQRBkVnoXeHawCbyMsThhzBO2t2
 cXJn2fRgBGMw2rFtSSuCA21K3Yw+HmiL1MkoV8H8SsdZmqJbXhjade1Pq/4lGcbOpfFH
 QYPp/GlR/X3sIP0heHBFy1oXlsq69u4oImyONv5XNeh3b1Jcrfcg+7EkHhSr3f8XfJFY
 Lz4Q==
X-Gm-Message-State: AB4q+uFq72J4DuF0dumR72PF3oQHwShoaGJ/S+AEWzBwDgeeawijRls6
 TVC5+6XRGqBV8TI3tjX8k2nNlvxCdCVJviS6EI8k3JVevMxz4u3CHEWRASJT/59uXTyUNiuPNiZ
 ziEeRnfh3r0H/q7ORXxHD/qqw6lerlNl8Mu0vCE/SOL7RbtM283BQn8XU/O74oQqm7xOr38I=
X-Gm-Gg: AZFdTZcgDqDki2qmBpsPfMnDtbZoNXbJxpo9Z+lceZKn8g1+mpN5duDcLC666iMODA7
 cY5Sj7k94sej9YBx3pOYP5tN0/SNcaiO1s8P4SsTukLRXdQSzCUGA7p1WPvDQ0PH5rgXXEyqGdn
 KZkjnUfDo1te5dVrvM0rLfFpTPjDg22Ka3IJM9/2vRZYd2hisRyKFiv8cFyZG9VjSWQyLGM7rRh
 3vWpknCG4Kq1rTxQj185qeH78oHjtlWmP6qE9+jfqwOx2SdZHGV9aG6aClUW5jK4Bczq11DONAB
 r+1FJMUPusZBRIY4WRMdNZ5njK9HkxFTf4rM/kaq4FFXMA2hL3uEuXCzApK9bneqKT0TWd1r/IL
 4DQ1gITG3rBy+p9oMY3Mz2K+AuMcm0mUDw1rkHJgvITkQTpX7+y7g26Fx3Ih+xYLdH0Av8xGApd
 /LbdRGHs/cz5I=
X-Received: by 2002:a05:693c:41db:10b0:386:a8e0:ac22 with SMTP id
 5a478bee46e88-389c33baea1mr6863994eec.0.1796913770425; 
 Thu, 10 Dec 2026 06:42:50 -0800 (PST)
X-Received: by 2002:a05:693c:41db:10b0:386:a8e0:ac22 with SMTP id
 5a478bee46e88-389c33baea1mr6863944eec.0.1796913769683; 
 Thu, 10 Dec 2026 06:42:49 -0800 (PST)
Received: from bhaskar-desktop.localdomain ([106.222.234.76])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389befc8e83sm17714876eec.26.2026.12.10.06.42.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 06:42:49 -0800 (PST)
From: Bhaskar Valaboju <bhaskar.valaboju@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 14:42:16 +0000
Subject: [PATCH v4 5/5] ufs: qcom: implement MCQ resource configuration for
 UFSHCI 4.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-ufs-mcq-v4-5-65b56cb79cf3@oss.qualcomm.com>
References: <20261210-ufs-mcq-v4-0-65b56cb79cf3@oss.qualcomm.com>
In-Reply-To: <20261210-ufs-mcq-v4-0-65b56cb79cf3@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1NyBTYWx0ZWRfX4p365ipiAzVH
 dhe4Wsi4TqrkoApSkTXCZViwq+S84S48knU+HXhdUiAanSFexviseKMGtO4boUOJAE3tm246jbw
 cHcEoSE9Bt/o77we2HmsQjVFJHHhPLvpeG3a/rk0essOFTnQbvmKg4izaCtHAHSwCc+12qn/0No
 gkGctVPrYiEmpihRxV5eyRHkYQdsacP02JVnLwmEmZEP/w4vFq376GXc+xfIadlbelw1yjfo9nr
 fEjt216EUDyQ5W2fQ+3AMU77ZT0OO7QWiYTnUy3nqvI0WhP5HfMoO5Vvztif4aD3SVgFiLbywwL
 +oBGaWuK5bx0yJP+jjQsQB2FdeG0OsXoPbFoPlZT+CO559UnwJ1zU5rFMd8UBg2Snw7P2Jv7UU1
 pJePeBuTzEMV575SYQXa6KIVMWW5wXOd7jRJcA7slJbFZOSUFjZRlyjrRjwwOrtBL7xrhawg7Fm
 LSjXu1VP3/lj8VK2Z/Q==
X-Authority-Analysis: v=2.4 cv=RaYFmFtv c=1 sm=1 tr=0 ts=6b1aba6b cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ouec130AJoygNlaUURN6KQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=KKAkSRfTAAAA:8 a=ubpR4IuRfpw5QprlBjAA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: uLSQ1OccfsLvGPk6daq_7WGkIu_-d23W
X-Proofpoint-GUID: uLSQ1OccfsLvGPk6daq_7WGkIu_-d23W
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1NyBTYWx0ZWRfX1SnxNtNArvBt
 5BHtlL2CWw9WrIbPP0a14X7nau9Y2rLo6ynAZNJiIQSJ3f5j4eqmA+vhC79l3cHoNKD3Gd0yOVU
 8/quG6GjnE2IhkSG/gPi95Xpx09xnN8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 phishscore=0 clxscore=1015 impostorscore=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 malwarescore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100057
X-Mailman-Approved-At: Thu, 10 Dec 2026 16:53:15 +0000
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

Implement ufs_qcom_mcq_config_resource(), wired into
ufs_qcom_hba_ops.mcq_config_resource, to locate the queue-0 config
bank and its doorbell/interrupt-status register banks on Qualcomm
UFSHCI 4.0 controllers.

The queue config bank is found through MCQCAP.QCFGPTR, as the UFSHCI
spec defines, rather than being hardcoded per SoC; add the QCFGPTR
field to ufshci.h for that. The Operation/Runtime bank offsets are
vendor-specific placement within the controller's "mcq" reg region,
which the qcom,sm8650-ufshc binding allows for eliza, kaanapali,
sm8650 and sm8750 (and requires for eliza). A node without an "mcq"
region returns -EOPNOTSUPP, so older Qualcomm controllers, and
UFSHCI 4.0 ones whose DT does not describe the region, keep using
SDB.

Let UFS_QCOM imply UFS_MCQ so Qualcomm builds get the MCQ path by
default.

Signed-off-by: Bhaskar Valaboju <bhaskar.valaboju@oss.qualcomm.com>
Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 drivers/ufs/Kconfig    |  1 +
 drivers/ufs/ufs-qcom.c | 31 +++++++++++++++++++++++++++++++
 drivers/ufs/ufs-qcom.h | 10 ++++++++++
 drivers/ufs/ufshci.h   |  4 ++++
 4 files changed, 46 insertions(+)

diff --git a/drivers/ufs/Kconfig b/drivers/ufs/Kconfig
index c7aa1b9984c..2c0f8f5c662 100644
--- a/drivers/ufs/Kconfig
+++ b/drivers/ufs/Kconfig
@@ -61,6 +61,7 @@ config UFS_PCI
 config UFS_QCOM
 	bool "Qualcomm Host Controller driver for UFS"
 	depends on UFS && ARCH_SNAPDRAGON
+	imply UFS_MCQ
 	help
 	  This selects the platform driver for the UFS host
 	  controller present on Qualcomm Snapdragon SoCs.
diff --git a/drivers/ufs/ufs-qcom.c b/drivers/ufs/ufs-qcom.c
index 6357fd82e12..584033ece4f 100644
--- a/drivers/ufs/ufs-qcom.c
+++ b/drivers/ufs/ufs-qcom.c
@@ -18,6 +18,7 @@
 #include <interconnect.h>
 #include <power/regulator.h>
 
+#include <linux/bitfield.h>
 #include <linux/bitops.h>
 #include <linux/delay.h>
 #include <linux/err.h>
@@ -649,12 +650,42 @@ static int ufs_qcom_device_reset(struct ufs_hba *hba)
 	return 0;
 }
 
+/**
+ * ufs_qcom_mcq_config_resource() - locate the MCQ register banks
+ *
+ * The queue config bank is found through MCQCAP.QCFGPTR, as the UFSHCI
+ * spec defines. The Operation/Runtime banks are vendor-placed inside
+ * the "mcq" reg region; without that region, MCQ is not available and
+ * the core falls back to SDB.
+ */
+static int ufs_qcom_mcq_config_resource(struct ufs_hba *hba)
+{
+	void __iomem *mcq_base;
+	u32 mcqcap;
+
+	mcq_base = dev_read_addr_name_ptr(hba->dev, "mcq");
+	if (!mcq_base) {
+		dev_dbg(hba->dev, "no \"mcq\" reg region\n");
+		return -EOPNOTSUPP;
+	}
+
+	mcqcap = ufshcd_readl(hba, REG_MCQCAP);
+	hba->mcq_cfg_base = hba->mmio_base + MCQ_QCFG_OFFSET(mcqcap);
+	hba->mcq_sqd_base = mcq_base + UFS_QCOM_MCQ_SQD_OFFSET;
+	hba->mcq_sqis_base = mcq_base + UFS_QCOM_MCQ_SQIS_OFFSET;
+	hba->mcq_cqd_base = mcq_base + UFS_QCOM_MCQ_CQD_OFFSET;
+	hba->mcq_cqis_base = mcq_base + UFS_QCOM_MCQ_CQIS_OFFSET;
+
+	return 0;
+}
+
 static struct ufs_hba_ops ufs_qcom_hba_ops = {
 	.init			= ufs_qcom_init,
 	.get_max_pwr_mode	= ufs_get_max_pwr_mode,
 	.hce_enable_notify	= ufs_qcom_hce_enable_notify,
 	.link_startup_notify	= ufs_qcom_link_startup_notify,
 	.device_reset		= ufs_qcom_device_reset,
+	.mcq_config_resource	= ufs_qcom_mcq_config_resource,
 };
 
 static int ufs_qcom_probe(struct udevice *dev)
diff --git a/drivers/ufs/ufs-qcom.h b/drivers/ufs/ufs-qcom.h
index 115565db7e9..70f39a8dc9d 100644
--- a/drivers/ufs/ufs-qcom.h
+++ b/drivers/ufs/ufs-qcom.h
@@ -107,6 +107,16 @@ enum {
 #define UNIPRO_CORE_CLK_FREQ_201_5_MHZ         202
 #define UNIPRO_CORE_CLK_FREQ_403_MHZ           403
 
+/*
+ * MCQ Operation/Runtime (doorbell + interrupt-status) bank offsets
+ * within the "mcq" reg region - vendor-specific placement, not fixed
+ * by the UFSHCI spec.
+ */
+#define UFS_QCOM_MCQ_SQD_OFFSET		0x5000
+#define UFS_QCOM_MCQ_SQIS_OFFSET	0x5040
+#define UFS_QCOM_MCQ_CQD_OFFSET		0x5080
+#define UFS_QCOM_MCQ_CQIS_OFFSET	0x50C0
+
 static inline void
 ufs_qcom_get_controller_revision(struct ufs_hba *hba,
 				 u8 *major, u16 *minor, u16 *step)
diff --git a/drivers/ufs/ufshci.h b/drivers/ufs/ufshci.h
index 6453464b043..ea3340b7886 100644
--- a/drivers/ufs/ufshci.h
+++ b/drivers/ufs/ufshci.h
@@ -75,6 +75,10 @@ enum {
 	MASK_EXT_IID_SUPPORT = 0x00000400,
 };
 
+/* MCQCAP - Queue Configuration Pointer, in units of 0x200 bytes */
+#define MCQ_QCFGPTR_MASK	GENMASK(23, 16)
+#define MCQ_QCFG_OFFSET(c)	(FIELD_GET(MCQ_QCFGPTR_MASK, (c)) * 0x200)
+
 enum {
 	REG_SQATTR		= 0x0,
 	REG_SQLBA		= 0x4,

-- 
2.53.0

