Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AD5D606A31D
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 12:17:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=f53vIx8h;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=crAIlRLU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S7xnm+7B
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id D367D406F6;
	Mon, 14 Dec 2026 12:17:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id za_5K2HOhatf; Mon, 14 Dec 2026 12:17:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A531B406CF
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797250665;
	b=rpaVPXPnxhIoF+B5mA0O98FyMTwK0wdhgRo6/yh2csxOL4Y5eIQW4GHFuQXFMB6li3gD
	 tpd6Zwb0yfQ6ZqBvBRYD7LoUWLzJMaZ8Xr+RO0Tc7OpIwINRIaPMOxh22Ra/l+ujzla5H
	 DOtPwUkB0hf7wiovRBrJinO8O4ZhN4JtitkD3VEN4ffBwrAllTFaxS3myNm5laUbVrSv9
	 UXLdT7W5Jh3EnYGxzsLyL7Hc3i5Lql6NQbMojWdHhuHgPidSTzkZ3gxq4NHTnGyaoLIpB
	 7PkpEBWUyyZ+rAQ2Wkj7obOoVloYyjc3uu/NRT9GjL+pp2iVgnttZt7CqnZHWpfBZ2g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797250665;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=s4ir0xWBsAIqqby26cdouqA8KkhEC7Uy+ypwUU/xhUg=;
	b=HweHiFTBblePYgV+OKCj9yH0r2VWmep2e9Kro4woQmYrJQAfdMYAUao2x6AHJ4yZTZ7f
	 U7Gc1DJame/C79rWLVi14vebJDZE4JZ59qLLBfnfUVwjhC+SBb8pfUIONHnDtoJyIpuxn
	 7GOmeassOSJx3MqlT/hQonQKhoGFAQraueArBzTajH9H8EVrYxZEYZVMDAQe+83SnJwNF
	 qxExHBaMifFQ3iVsIV+7dFiT1wji6pObsi62rdhOH5HT90kD5YMaZKhS46V08zgTjcUqD
	 i0xz7Qv9wO2mhclO0+W0qpOEj6IzkbIYVlY35ao7ull8EqZgsDBTmT7h5Vl7guXdDxQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797250665;
	bh=s4ir0xWBsAIqqby26cdouqA8KkhEC7Uy+ypwUU/xhUg=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=f53vIx8hpXUtHIh3XtfoVgEMVjY2IE/c8pxOGet74bYnDXSWBzhwmR+lSs1BfWkBU
	 kbstA+/tL5ul/TDrwnO/MSoaTg/ztzSxcbwxN3AiY7bMUs/buRkEZ6CgYQ6QTPMmHx
	 600yc2SD/cm8y88hB8lfOvjWCLwYVBW73yC1VypVD8YSbMEZmb6/L+Xd31dxtOOBTn
	 w7Linkgj9f7QbeJXwAFvsH6xlA/ko/h1a69r9G0rESJKyhFKsO1Cc8Beeabq5fLxYY
	 JcSuXUGNYFJVAa0HHxmpdkUGWb/obWAIi5FS48n9AWAbYK0CA66XV8y0EfMxpnR+i4
	 VO5+f7ETBCzHg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id A531B406CF;
	Mon, 14 Dec 2026 12:17:45 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 924ED2DF
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 12:17:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 844A5606E7
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 12:17:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id L5EZQsa_Mm1w for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 12:17:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C771E606DE
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=205.220.168.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.168.131;
 helo=mx0a-0031df01.pphosted.com; envelope-from=igor.opaniuk@oss.qualcomm.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com
 header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1
 header.b=crAIlRLU; dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=S7xnm+7B
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by smtp3.osuosl.org (Postfix) with ESMTPS id C771E606DE
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 12:17:40 +0000 (UTC)
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BEBHSwZ3307803
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 12:17:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 s4ir0xWBsAIqqby26cdouqA8KkhEC7Uy+ypwUU/xhUg=; b=crAIlRLUTFL+6wae
 YluCZJAfB+W3eAiLcW8+rB1zCE5aTCcSTXVqV2Ky5xhRtwJUlCCxe5RNdCS8n2ua
 4fyZE9JzI0r8p8csFRbKzzI8IKD4MF9+up86yZq3lkI6uKAnAZjAQ5UywYEtw3m2
 TXqgwvtQxZccxBpH9+NzCfwvnV5CRBn7PIJx2BHKRYgO0bvmBr+kgbxk3FzBgguR
 OZdYKEPW0YLpuUyswWrxfbC8va+Oo7iWnvSJ7AQZdTYGfjeeUAgLnxZC5psycJOo
 4zvwxIXKe1CYQSBsrc6F9hH2bW1RuhVy/BskIZ17tqlX7V7/pyXOFjAAFH9ynrOb
 rJCqTQ==
Received: from mail-yw1-f199.google.com (mail-yw1-f199.google.com
 [209.85.128.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdd98r2g-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 12:17:40 +0000 (GMT)
Received: by mail-yw1-f199.google.com with SMTP id
 00721157ae682-8b3b7d66416so42743337b3.3
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 04:17:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797250659; x=1797855459;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=s4ir0xWBsAIqqby26cdouqA8KkhEC7Uy+ypwUU/xhUg=;
 b=S7xnm+7BrjokOZDBz7BfXTpNTJBwddpOfCBrZm6YcbUWa5tJuzjNVH3lJ9E42DoApj
 Uw8XKF53rJBt1I6GEBs2bXq3EnAMxyDUBaiIiqrB6STsOkQ/UJ/o/TnqkiSYF+BTMLAB
 wPYfs5ty2OSZ76yAPzeufbCJ68+P7znOxWDxlDVL4inR1eJEFZauYjayS1yZ6VLWoCKU
 B/HyfATvjuPk1Jh01pqtIEFQ6jAVSz8XpzQ9/UmmcSLR6PNBYPOjqHXy7P31Ufb2O4P0
 nZeEimB1B+rFl0DZmfdOgBP5VHsfH/KLlfAEEN5mo1s6xEBIPk5iqUSvrsotoZMQbl88
 enUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797250659; x=1797855459;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=s4ir0xWBsAIqqby26cdouqA8KkhEC7Uy+ypwUU/xhUg=;
 b=hzeFXjVC0cx9mqs2UYt9fQLQGsQOBqP56L3i0DdKA0b6MWLNwmT3HYcZc7vxkd4cCY
 RSoHFVmhi0YbE/M0KtT+wO5Ew0Zkt8WmNjfH2RnTz80C9OmGbGhSlccN9D0YCNESbp/S
 HWTWLB6XxOQ4Uyg36TOoJRDQS01F69zr5W8oGgeWo/B6cAvvLtmVXM1nr1LqtPpIXsyk
 AOGW0AprB9dKpOjBa4X5dwWUlrw1blQuX6bdC3hJDS7rabYzEiQocP/k+zGV2QGLPhQz
 abRgvCAgmGbvMO+hpDXbXyd8xrU9P0nJ/QmCXqlN2hz1xQfCrw3oEj1qOeE5XDyJdKqE
 j2wQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHTnOSryDKWzH6X+AMcw+57LWle36jqTgoZ9uOLWFV4Jr3BC3/wpZjkURU/Nf53BIUYTmn+Kcw=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uE+NVkjtETgLQNvWtad3+wfPqXyUL4xifmyG/GnIEoC6tePi1Oc
 BBxpXC7Q+wD9edb4krKraUCneedJBDJpuF0R2fnYfqzKcek2KvdOrbQ41/6Go/djO6ma3/ZhJLg
 uSRAsEfBKBF8osg5OMEaqFw3aCcENud2RQapy6orR+rvG3pW1Nu90Jo6N6FNQFgO52kdll/ScjD
 k/T6LOfFdNG5trIyQKHQv5/3rbsVSQCL6GC1eAo3riN1ECzQ==
X-Gm-Gg: AZFdTZfG05BMX+6m2FDDB61Lpo1YS9vlwV8f2LZgsB9B6io0wOLIAwarU+G/xAnt9iC
 sXeqqg7LzbWsfgqxQpv2agDKlbb6DnXjlaaIxND8hSheJDHQKEMnZn9Rh+JeidZM34SvX1Nve92
 qOfAchd8bw8lYeP+VfIJhn2vuDrxgPUkS+q5o5eQeLG7682RzJpuEtRN8=
X-Received: by 2002:a05:690e:4848:b0:680:2929:806c with SMTP id
 956f58d0204a3-68067e20cd1mr1255009d50.129.1797250659056; 
 Mon, 14 Dec 2026 04:17:39 -0800 (PST)
X-Received: by 2002:a05:690e:4848:b0:680:2929:806c with SMTP id
 956f58d0204a3-68067e20cd1mr1254993d50.129.1797250658587; Mon, 14 Dec 2026
 04:17:38 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261126-msm-sdhci-wait-send-cmd-v3-0-cf38d2d321b8@oss.qualcomm.com>
In-Reply-To: <20261126-msm-sdhci-wait-send-cmd-v3-0-cf38d2d321b8@oss.qualcomm.com>
From: Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 13:17:27 +0100
X-Gm-Features: Aa3M54oFk5XYxBlWj0x7DZ8k31BQkSRr2Vxda-AbguRhvgDTFIfLpdlfdCDYHzU
Message-ID: <CAPzfCAa-Q5Wtd-M39NvFmHTU7DqCdO4yCf_djDvUtq46ou2EjQ@mail.gmail.com>
Subject: Re: [PATCH v3 0/2] mmc: msm_sdhci: drop the 1 ms delay after every
 command
To: Sumit Garg <sumit.garg@kernel.org>, Peng Fan <peng.fan@nxp.com>,
 Jaehoon Chung <jh80.chung@samsung.com>,
 Tanmay Kathpalia <tanmay.kathpalia@altera.com>, u-boot-qcom@groups.io,
 u-boot@lists.u-boot-project.org
Cc: Casey Connolly <casey.connolly@linaro.org>,
 Neil Armstrong <neil.armstrong@linaro.org>, Tom Rini <trini@konsulko.com>,
 Stephan Gerhold <stephan.gerhold@linaro.org>, Sam Day <me@samcday.com>,
 Jorge Ramirez-Ortiz <jorge.ramirez.ortiz@gmail.com>,
 Dzmitry Sankouski <dsankouski@gmail.com>,
 Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>,
 Aswin Murugan <aswin.murugan@oss.qualcomm.com>,
 Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=ApN7T+9P c=1 sm=1 tr=0 ts=6b1fde64 cx=c_pps
 a=72HoHk1woDtn7btP4rdmlg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=u8J1f0pzMWzEzPzHY-UA:9 a=QEXdDO2ut3YA:10 a=kA6IBgd4cpdPkAWqgNAz:22
X-Proofpoint-GUID: WcjW_qUsgMSUGGVqG2-3sgfW2VCH6E2i
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0OCBTYWx0ZWRfXyT8BmAAk7uaJ
 V5M7u+qkTceBhJ8mfkNCDxYuQtG7yFQKkUlIf2SjBQFo7PAk1fk5DCYpAp8MO0W2MMmxvhCjPXY
 pxV8OH7VJuS6kPjERviffhwJ4S2HAvip1TytY6gB3irFnwB7IxMe4o6aE7xXONQFzBgLdswSk9b
 h5QXqXsZ2UTyyB6SgHYomTBxT/mU/SduLFfjZi2qrm6fUtW4nprOJFMLK1ejc7ZRAzV/20ijR9D
 wMmnQ9EFjxsbdHYAzAqYsJmnCQHwNxsiAvv4x1QDHa4QPpC6zb/QJFvfjJLluJ5hdOWJTfS824t
 h503M9QT6GAaXdvFtiXnAxte9KIsxfGdJ5F9R3R8y1JUd4tbPUN3tsBee1S03LZz292JW3fpHz4
 KyZxretzgkyAxKXzHbvfhVKBRvuFqZwwTYrVJa1j33xJ3BERv6WfVK3BpzhP/j28JlpNbg0WytS
 pC6Tp2cmP8jPI01rkbg==
X-Proofpoint-ORIG-GUID: WcjW_qUsgMSUGGVqG2-3sgfW2VCH6E2i
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0OCBTYWx0ZWRfXxIsIwMt3Nbqn
 UG8gsMmAYz4jWLxhu7+vOyEWrVhgM43sESbt40rzN7di6c+qTa7J+a+OXTbRyADofg8D4fJbq9U
 1EEKEbZMIYfAzcD4UmLNTacjByzRJqs=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 phishscore=0 impostorscore=0
 lowpriorityscore=0 adultscore=0 suspectscore=0 bulkscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140048
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Peng, Jaehoon, Sumit,

On Thu, Nov 26, 2026 at 3:30=E2=80=AFPM Igor Opaniuk
<igor.opaniuk@oss.qualcomm.com> wrote:
>
> msm_sdhci sets SDHCI_QUIRK_WAIT_SEND_CMD, a 1 ms sleep after most
> commands. It costs 2 ms per multi-block read and caps USB mass storage
> on an Arduino UNO Q at 46 MB/s instead of 201 MB/s.
>
> v1 only dropped the quirk. Stephan Gerhold found that this breaks SD
> card detection on DB410c, DB820c and RB3 Gen 2: the CMD55 after the
> first ACMD41 fails with a response CRC error.
>
> Root cause:
>
> The same failure exists on eMMC, where MMC_QUIRK_RETRY_SEND_CID hides
> it: the CMD2 after the last CMD1 fails on its first status read with
> INT_STATUS 0x00028000. Both cases are a CRC-checked command that
> follows an R3 response.
>
> After an R3 response the controller keeps a latent command CRC error:
>
> - it is not visible: INT_STATUS reads 0 before the next command;
> - it does not expire: the next command fails even 10 ms later;
> - it is removed by a status clear issued a few SD clock cycles after
>   the R3 command has completed. The clear sdhci_send_command() does at
>   completion is too early.
>
> The quirk worked because it delayed that clear by 1 ms.
>
> Testing results:
>
> Arduino UNO Q (QRB2210, qcom,sdhci-msm-v5, eMMC, ADMA). A status trace
> was added to sdhci_send_command(); the identification clock is
> 188 kHz, 5.3 us per cycle. Each line is the first CMD2 of "mmc rescan"
> with the quirk dropped:
>
>   Without patch 1                                    CMD2 result
>     as is                                            fails   6/6
>     50 us .. 10 ms wait before the CMD2              fails   3/3 each
>     final clear of the CMD1 delayed by 1 .. 8 us     fails   6/6 each
>     final clear of the CMD1 delayed by 12 .. 32 us   passes  6/6 each
>
>   With patch 1 (85 us at this clock)
>     as is                                            passes  30/30
>     1 ms wait before the CMD2                        passes  10/10
>     10 ms wait before the CMD2                       passes  10/10
>
> The 1 ms case has the gap of the SD ACMD41 loop. With patch 1 the CMD2
> is sent once per initialisation, without the retry.
>
> Both patches, no trace:
>
>   eMMC mode                          HS400 (200 MHz)
>   1 GiB "mmc read"                   302 MiB/s
>   CRC32 of the first 128 MiB         same in U-Boot and Linux
>   Linux boot from the eMMC           ok
>
> v3, each patch by itself, same trace; "CMD1" is the duration of one
> CMD1 in sdhci_send_command():
>
>                                      first CMD2      CMD1
>   quirk dropped, no patch 1          fails  10/10     587 us
>   patch 1, quirk still set           passes 20/20    1586 us
>   patches 1 and 2                    passes 20/20     674 us
>
> A host that keeps the quirk waits its 1 ms once, not 1 ms plus the new
> delay. Both patches without the trace: HS400, 1 GiB read at 302 MiB/s,
> Linux boots from the eMMC.
>
> Stephan Gerhold tested v2 on DB410c with eMMC and SD.
>
> Not tested:
>
> - SD cards and other boards by me: the UNO Q has no slot.
> - Other SDHCI hosts: patch 1 is in the common sdhci.c.
>

It still applies on main as of 8 December, and I retested it there on
the Arduino UNO Q today: eMMC in HS400, reads fine, Linux boots.

Patch 1 touches the common sdhci code, so I'd appreciate a look from
the MMC side in particular.

Thanks,
Igor
> ---
> Changes in v3:
> - Patch 1: the new delay is an "else if" of the
>   SDHCI_QUIRK_WAIT_SEND_CMD check, so a host with the quirk does not
>   wait twice (Stephan).
> - Patch 1 stays unconditional rather than behind a quirk: it applies
>   only to responses without CRC (CMD1, ACMD41) and lasts 16 SD clock
>   periods. Say if a quirk is preferred.
> - Collected Tested-by from Stephan.
> - Link to v2: https://lore.kernel.org/r/20261123-msm-sdhci-wait-send-cmd-=
v2-0-5de53eb34ff6@oss.qualcomm.com
>
> Changes in v2:
> - New patch 1: delay the status clear after a response without CRC
>   (SD detection failure reported by Stephan).
> - Patch 2: commit message reworded ("after most commands", Tanmay) and
>   shortened. The code is unchanged.
> - The Reviewed-by tags from Aswin and Tanmay are not carried over: the
>   patch now depends on a new sdhci.c change that they have not seen.
> - Rebased on snapdragon/qcom-next.
> - Cc the maintainers of the boards that use the driver.
> - Link to v1: https://lore.kernel.org/r/20261030-msm-sdhci-wait-send-cmd-=
v1-1-6ef678db1585@oss.qualcomm.com
>
> ---
> Igor Opaniuk (2):
>       mmc: sdhci: delay the status clear after a response without CRC
>       mmc: msm_sdhci: drop SDHCI_QUIRK_WAIT_SEND_CMD
>
>  drivers/mmc/msm_sdhci.c | 2 +-
>  drivers/mmc/sdhci.c     | 9 +++++++++
>  2 files changed, 10 insertions(+), 1 deletion(-)
> ---
> base-commit: 36d2b7b46c77b44021f0a6f36684a123e5560492
> change-id: 20261030-msm-sdhci-wait-send-cmd-4383f2792022
>
> Best regards,
> --
> Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>
>
