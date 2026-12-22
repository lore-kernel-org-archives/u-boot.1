Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E97D3606A31A
	for <u-boot@archiver.kernel.org>; Tue, 22 Dec 2026 10:48:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=USuhgeII;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RL0GnEsI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KqmaXKF4
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id B9C9B40471;
	Tue, 22 Dec 2026 10:48:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2K-UStRP8mlr; Tue, 22 Dec 2026 10:48:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5A3CD4048A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797936524;
	b=NcdYgHCHI5D3I767S38yVPA2IxAOAOE8lEkZCvM6TmOZhqG8cX4rjV6HZLolUcrKYqXg
	 l2c6odxECDlpVwCFQadrDd+hVMSoNPrhJuYmfXuBXZo1dccEBcz171h8fCH/9khdn4A4u
	 2I6RCGjtkhkB0KX/0GUUUSwcaiKV8bkThrDFDQsusz0qL+WOvEguCixmDK2bo4X2xqOLW
	 3gXhV5tKT+WxoW8tUWl5G1OF5+2/i/AFhPkCC5IoqTj6nhvTZ+WPuGRQPTxpXaFyYn1xR
	 5VI63nOLoWgM9IGxoGKvaerbzGcTIrUmWgRK7PaRvNfPqPdKYOII2MNEiDxYdU9drwA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797936524;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Kpy325TfGyADrpFV1fBN0cWw2IWtgRh0BnrC7ylMUqY=;
	b=AKPV0Th05PemVNz45jb5jsQ6Nl7MFtb28xNeLFVPROThuO1HTxKJf6OXl6cVGWOUuyJe
	 zPnG3A1KHcXhOlDAm+lvNbL9ecRd1yFDGxQf8o2jwy1P0nsR5MUI6Y4DwnTF/cdTlB1lU
	 ozSmYo21FLuejvjWxfgjjFqoWryx0E8JID1JaiEo4nvuyuj2THGwhU2Vfcz95XhSERJW9
	 D1zUJVFs32UAZCBdhH9AQr2pFnlgWpSnAYEprnKjIbbPop/EsgSahANWawmK09XxFxtgE
	 nBQvdZjEcCLXx22vOKzMZ7wCgscvYW1crUC0h6e7EL6Upde9NAbSzp9ap2HFwhlMTXg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RL0GnEsI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KqmaXKF4;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797936524;
	bh=Kpy325TfGyADrpFV1fBN0cWw2IWtgRh0BnrC7ylMUqY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=USuhgeIIrUozEd0za8LptYRL91reW8AQC1l2BYgLV/U1WVh2Ds52sf8Y8M2kI+Ire
	 hPr8yA2i2AIxDB/AY4lzxORUzBewFL6Mc7Kr9mg1utXNCUQbQ2KlSYHo0m05TcF4FJ
	 O6jNwuARWAWVS/86QH36XoljyPn/1uUG0o6Rzkos7lsrrbGov2In4F+kyPyGgfOa9z
	 N2ztRE+TgeYa6K6UjhndQhQGM7RbjeFVEJTYLQ7R1PrdkzdnN0P/uqymruMT0p95d1
	 buu5srhY/pjyRuZmtqyO0WbcNJwkwUdHwejJ5MbPtfCjpiFU5MZBDxWFk5HX79th14
	 WDQ+yhnNkJ5Ew==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5A3CD4048A;
	Tue, 22 Dec 2026 10:48:44 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 42B03105
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 10:48:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 33E524048A
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 10:48:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QSps65y3Muic for <u-boot@lists.u-boot-project.org>;
 Tue, 22 Dec 2026 10:48:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1B2F640471
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=205.220.168.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.168.131;
 helo=mx0a-0031df01.pphosted.com; envelope-from=aswin.murugan@oss.qualcomm.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com
 header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1
 header.b=RL0GnEsI; dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=KqmaXKF4
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 1B2F640471
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 10:48:40 +0000 (UTC)
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BM9BVGN1973189
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 10:48:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 Kpy325TfGyADrpFV1fBN0cWw2IWtgRh0BnrC7ylMUqY=; b=RL0GnEsIjqHfsPq4
 tLdjyO6fln3lb8WRyp4h40beLgR1t/olcYCMgybYFq1TLyPNZevmG/LhHmpZ1uYc
 jFsqf1CBgWWknBIDrb+OJdrx3obnS1OTmpsuZJnL9g6nBQO0yfyjmPfZJyOsAoOC
 ekjBSpJ+2+8KoC/bSjF48gdXe/acnXFIL7TaksMo3mkBI+T/fYSEFq1F+wiL3yk/
 yxulqSOuGUiq0hPsXsXmE54b0v7UjK+FDVeiTX1rUk0GPolOk+T4dmpNjRqQ0Fw9
 YjH2pPPTRbSWYL95XACJoii6c/AkDN+6GLIMyZB0mDoe6mivF2GE2KWsqWScsOMB
 m36KZQ==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com
 [74.125.82.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq64s41bd-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 10:48:39 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id
 5a478bee46e88-341eff9e381so1376128eec.1
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 02:48:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797936519; x=1798541319;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=Kpy325TfGyADrpFV1fBN0cWw2IWtgRh0BnrC7ylMUqY=;
 b=KqmaXKF4WmLzW9rhgwCRwCoC7bUOYKIafn3iA2yZbAPeHrzSKUE2n1iAdq7EfPb6jp
 CkYp39gkohExLKecSJVaTo/TX9XOV4rH0Lzey9t5319/CTUH4oJANCixjHT75+IUd4jC
 Kjh7XuMI9Kq5PFlHtMRcMK625zqwcYFFaaaGP1QmDKsNgssQKgt6JTUiYW6u4vWxKYEP
 vKHoV/pOcR4Vnj6qQKxvXR6bzg6cmOpez++lhDkNP/sMMVs+IKtvEGL5StjkWOwmrR02
 t+3J7KKhUW4Y+M+z7R7l8IsHM6dQYwfzribcpLGdHWs9dbcPZDOgL02iUyKoP8MgG/BS
 9Hag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797936519; x=1798541319;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Kpy325TfGyADrpFV1fBN0cWw2IWtgRh0BnrC7ylMUqY=;
 b=UxACOX9+MFVY76wOMGEUXaPtUVPLAaD4bINBz2FM+PLC6cwJHTVYRhFg4QWgfdDd2V
 Mg2xwdxWQicIpDZj7VGe781ltTg2d2AWsLUlwYBe/IC5uXVrzDfSGkrY3fbdg8MrXgMI
 eJuYJbtwJOzDNzizkf71a7PFui9+uP8cj4hpj7rmgy90G+Sm2328d8d2j/mJVmjv+1JE
 RHMl+EG8/FbwW4RNikYFGP0xq34NB3bN2aqJbkSXxSTcT/SmV5elOAH5HbvwuX3MA210
 WKOKDizRbijnBNitb1NXVeyxbM666VqykupuBlMR2Uh8p3Tg5h6QWNrUXLqvRtJ2ZWKL
 YN+g==
X-Forwarded-Encrypted: i=1;
 AL+hErFnjSpCmmMKNzesqkb3+CvPYQ9JwtYQ0HoLnclhUJnS1H3sZa66N2K3t5/ty1tJkmgzTscKK/Y=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uGultwoRd9l/qXAiqR/XbUZTGFG9BJMlG8j1Z3L6WM00VryO1Qb
 sXmIEtchchKTccdI2qD5WRWKKViZE5UQb1BzOcYDh4QsBjO4y4lGvzvQQbCCHr/tBiHzHv6+lSE
 nu30DihiVo4r9pUmSfqF9HAFqIQAZ5jFwaWci8oeJ5arNKuNIfpA/z4cTepARltA/2i/UyqU=
X-Gm-Gg: AZFdTZfu9rK1FFWiYpUtz1/mPt0gC4DLSZOe8iadWR9JZ3Mn7zKoxgVeOx9sO0QY58n
 ZGPU23R5swQ9kStvjxFENl1ePuFggYsjW/1nWwiD4gI8kyOJ56HFRkJnadlo/mhaOEHbIGsFEgB
 ReDMiNLkTpDELtC9YgAjbpMYzSN2zaaMQvcR7QQdUDSiTdwGDNufxXX4c+ICp8gYlujdb2j30aR
 ldXsPLlN3rBItN7wozy4wtf/wkpmCv73cx7xbBHuz804KhTp43VfRfcUeWBXUNMFRjZgpHjnRgw
 2NloJPj9vaT+hqPwErEJFxEL1ucJP7Rw/STLk/AfVLOt0lirtqnP7kCjUH/j8w89MzMnpG5lblx
 GIcqmXAGhH1cLo1A4KAZK9mJKqnMJYNnut+cXSdqWfWWDgCbrNGurnZm4VORpspUpeVzWkWZCPv
 i0yVPdV+e/4GpmOgat
X-Received: by 2002:a05:7300:7486:b0:386:a8de:2bfc with SMTP id
 5a478bee46e88-38b182d1fc9mr2179643eec.6.1797936518818; 
 Tue, 22 Dec 2026 02:48:38 -0800 (PST)
X-Received: by 2002:a05:7300:7486:b0:386:a8de:2bfc with SMTP id
 5a478bee46e88-38b182d1fc9mr2179604eec.6.1797936518148; 
 Tue, 22 Dec 2026 02:48:38 -0800 (PST)
Received: from [10.152.202.155] ([202.46.23.19])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a36687fsm32408522eec.20.2026.12.22.02.48.32
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 22 Dec 2026 02:48:37 -0800 (PST)
Message-ID: <9b705d80-cf44-4262-96e9-df2d7f2940dd@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 16:18:30 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 4/9] phy: qcom: add QMP USB3 PHY driver for Shikra
To: Sumit Garg <sumit.garg@kernel.org>
Cc: casey.connolly@linaro.org, neil.armstrong@linaro.org, trini@konsulko.com, 
 lukma@nabladev.com, marek.vasut+usb@mailbox.org,
 balaji.selvanathan@oss.qualcomm.com, Michael.Srba@seznam.cz,
 quentin.schulz@cherry.de, nikroks@mainlining.org, jbx6244@gmail.com,
 u-boot-qcom@groups.io, u-boot@lists.u-boot-project.org,
 Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>
References: <20261207120226.3658324-1-aswin.murugan@oss.qualcomm.com>
 <20261207120226.3658324-5-aswin.murugan@oss.qualcomm.com>
 <179742987545.2855751.5424298608542592855.b4-review@b4>
Content-Language: en-US
From: Aswin Murugan <aswin.murugan@oss.qualcomm.com>
In-Reply-To: <179742987545.2855751.5424298608542592855.b4-review@b4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAyNiBTYWx0ZWRfXycUkOrsM7e2n
 cjeInh9WwBsNZnYIiA/bIqnEwTLulTuO3ZD7GPVwZJFjGGWJf6vbW5ADgSPb1APWzZDPzYqsnav
 dPyqY37LttFg54dZGpJ+u8EDILYFRmor23Udd7jGZFqRaoajEcx1gfSda18XDzlEHT4p0p2ObPW
 XooaKY9SOTJgTN6Q6OWxqrHcWMTctX+2lKWLip25krwWrntBOSCz6Vhd9Ll5nmVFcljKqxI4n//
 fGJpUR5u6zpeRINKiNrKXrOFqmgj9t+E4BipXx+jw42ll8mq+00PUuwIBpUCVp0p8JtDZWpDeFV
 8lq1CrLaBoJ5RYjr36wucq77FDs1qxg9ht8OZFUqNVx+u2WGwtuU2t2CAbv+uIshVCiGXnJtgRS
 +hP8jY6lrS6LXaIbQqainKvE2LW5dKa/IH5ZMFacV3hqyOmKNmofGrkJTDQQjljr28nBx07oZC5
 GfOE88crFQyW5mkhg3A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAyNiBTYWx0ZWRfX2iHBEuEVq24d
 VM6GKo0GfwyYwfmiw9tev1plpGvjNRhdJpM/mZ8lFQxxar0+haqJsv7gFFD9+hMf8GAfnZJbmR9
 gFxbLnLE7aOzsfJdWySaK1KDzBME9YU=
X-Proofpoint-ORIG-GUID: ZbIR1wcdq6lr-eO_Cuile0y6AvnlFi6E
X-Proofpoint-GUID: ZbIR1wcdq6lr-eO_Cuile0y6AvnlFi6E
X-Authority-Analysis: v=2.4 cv=Yb8odARf c=1 sm=1 tr=0 ts=6b2a5587 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=9AdMxfjQAAAA:20 a=EUspDBNiAAAA:8 a=G0zKxRkDqQaRJoZBkxkA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22 a=bA3UWDv6hWIuX7UZL3qL:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 clxscore=1015 impostorscore=0 phishscore=0
 priorityscore=1501 adultscore=0 lowpriorityscore=0 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220026
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-22.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Sumit,

On 12/16/2026 7:34 PM, Sumit Garg wrote:
>> Shikra USB3 QMP PHY uses a single-PHY DT binding (#phy-cells = <0>),
>> which is not supported by the existing QMP combo PHY driver.
>>
>> Add a dedicated USB3-only QMP PHY driver for Shikra, porting the PHY
>> initialization sequence and configuration tables from Linux
>> drivers/phy/qualcomm/phy-qcom-qmp-usbc.c[1]. The driver is a
>> stripped-down version of the Linux QMP USB-C/DP combo PHY driver,
>> retaining only the USB3 functionality and omitting the DP logic
>> that is not required.
>>
>> The driver is selected through PHY_QCOM_QMP_USB3_LEGACY and enables
>> USB3 PHY bring-up on Shikra platforms.
>>
>> [1]: https://github.com/torvalds/linux/blob/master/drivers/phy/qualcomm/phy-qcom-qmp-usbc.c
>>
>> Tested-by: Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>
>> Signed-off-by: Aswin Murugan <aswin.murugan@oss.qualcomm.com>
>>
>> diff --git a/drivers/phy/qcom/Kconfig b/drivers/phy/qcom/Kconfig
>> index 1fdadaccb12..b1748055448 100644
>> --- a/drivers/phy/qcom/Kconfig
>> +++ b/drivers/phy/qcom/Kconfig
>> @@ -32,6 +32,13 @@ config PHY_QCOM_QMP_UFS
>>   	help
>>   	  Enable this to support the UFS QMP PHY on various Qualcomm chipsets.
>>   
>> +config PHY_QCOM_QMP_USBC
> The commit message needs an update: it still says the driver is selected through
> PHY_QCOM_QMP_USB3_LEGACY, and the Shikra DT rather uses #phy-cells = <1> (phys =
> <&usb_qmpphy QMP_USB43DP_USB3_PHY>). Also please point to the Linux commit/tag this is ported
> from rather than a GitHub master link.
>
>> +	bool "Qualcomm QMP USB-C PHY driver"
>> +	depends on PHY && ARCH_SNAPDRAGON
>> +	help
>> +	  Enable this to support the USB3-only QMP PHY (v3) found on
>> +	  Qualcomm chipsets such as QCM2290/QCS615 and derivatives.
>> +
>>   config PHY_QCOM_QUSB2
>>   	bool "Qualcomm USB QUSB2 PHY driver"
>>   	depends on PHY && ARCH_SNAPDRAGON
>> diff --git a/drivers/phy/qcom/Makefile b/drivers/phy/qcom/Makefile
>> index 714013dc572..2e9d3b35294 100644
>> --- a/drivers/phy/qcom/Makefile
>> +++ b/drivers/phy/qcom/Makefile
>> @@ -3,6 +3,7 @@ obj-$(CONFIG_MSM8916_USB_PHY) += msm8916-usbh-phy.o
>>   obj-$(CONFIG_PHY_QCOM_QMP_COMBO) += phy-qcom-qmp-combo.o
>>   obj-$(CONFIG_PHY_QCOM_QMP_PCIE) += phy-qcom-qmp-pcie.o
>>   obj-$(CONFIG_PHY_QCOM_QMP_UFS) += phy-qcom-qmp-ufs.o
>> +obj-$(CONFIG_PHY_QCOM_QMP_USBC) += phy-qcom-qmp-usbc.o
>>   obj-$(CONFIG_PHY_QCOM_QUSB2) += phy-qcom-qusb2.o
>>   obj-$(CONFIG_PHY_QCOM_USB_SNPS_FEMTO_V2) += phy-qcom-snps-femto-v2.o
>>   obj-$(CONFIG_PHY_QCOM_SNPS_EUSB2) += phy-qcom-snps-eusb2.o
>> diff --git a/drivers/phy/qcom/phy-qcom-qmp-usbc.c b/drivers/phy/qcom/phy-qcom-qmp-usbc.c
>> new file mode 100644
>> index 00000000000..c1d79b96cbe
>> --- /dev/null
>> +++ b/drivers/phy/qcom/phy-qcom-qmp-usbc.c
>> @@ -0,0 +1,534 @@
>> +// SPDX-License-Identifier: GPL-2.0-only
>> +/*
>> + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
>> + */
>> +
>> +#include <clk.h>
>> +#include <dm.h>
>> +#include <dm/device_compat.h>
>> +#include <dm/devres.h>
>> +#include <dm/uclass.h>
>> +#include <generic-phy.h>
>> +#include <reset.h>
>> +#include <power/regulator.h>
>> +#include <usb/tcpm.h>
>> +#include <asm/io.h>
>> +#include <linux/bitops.h>
>> +#include <linux/compat.h>
>> +#include <linux/delay.h>
>> +#include <linux/iopoll.h>
>> +#include <linux/err.h>
>> +
>> +#include "phy-qcom-qmp-common.h"
>> +
>> +#include "phy-qcom-qmp.h"
>> +#include "phy-qcom-qmp-pcs-misc-v3.h"
>> +
>> +/* QPHY_V3_PCS_MISC_TYPEC_CTRL-equivalent bit, USB3-only PHY */
>> +#define SW_PORTSELECT_MUX			BIT(1)
>> +#define SW_PORTSELECT_VAL			BIT(0)
>> +
>> +#define PHY_INIT_COMPLETE_TIMEOUT		10000
>> +
>> +#define RESET_SETTLE_DELAY_US			10
>> +
>> +struct qmp_usbc_offsets {
>> +	u16 serdes;
>> +	u16 tx;
>> +	u16 rx;
>> +	u16 tx2;
>> +	u16 rx2;
>> +	u16 pcs;
>> +	u16 pcs_misc;
>> +};
>> +
>> +static const struct qmp_usbc_offsets qmp_usbc_offsets_v3_qcm2290 = {
>> +	.serdes		= 0x000,
>> +	.tx		= 0x200,
>> +	.rx		= 0x400,
>> +	.tx2		= 0x600,
>> +	.rx2		= 0x800,
>> +	.pcs_misc	= 0xa00,
>> +	.pcs		= 0xc00,
>> +};
>> +
>> +static const struct qmp_phy_init_tbl qcm2290_usb3_serdes_tbl[] = {
>> +	QMP_PHY_INIT_CFG(QSERDES_COM_SYSCLK_EN_SEL, 0x14),
>> +	QMP_PHY_INIT_CFG(QSERDES_COM_BIAS_EN_CLKBUFLR_EN, 0x08),
>> +	QMP_PHY_INIT_CFG(QSERDES_COM_CLK_SELECT, 0x30),
>> +	QMP_PHY_INIT_CFG(QSERDES_COM_SYS_CLK_CTRL, 0x06),
>> +	QMP_PHY_INIT_CFG(QSERDES_COM_RESETSM_CNTRL, 0x00),
>> +	QMP_PHY_INIT_CFG(QSERDES_COM_RESETSM_CNTRL2, 0x08),
>> +	QMP_PHY_INIT_CFG(QSERDES_COM_BG_TRIM, 0x0f),
>> +	QMP_PHY_INIT_CFG(QSERDES_COM_SVS_MODE_CLK_SEL, 0x01),
>> +	QMP_PHY_INIT_CFG(QSERDES_COM_HSCLK_SEL, 0x00),
>> +	QMP_PHY_INIT_CFG(QSERDES_COM_DEC_START_MODE0, 0x82),
>> +	QMP_PHY_INIT_CFG(QSERDES_COM_DIV_FRAC_START1_MODE0, 0x55),
>> +	QMP_PHY_INIT_CFG(QSERDES_COM_DIV_FRAC_START2_MODE0, 0x55),
>> +	QMP_PHY_INIT_CFG(QSERDES_COM_DIV_FRAC_START3_MODE0, 0x03),
>> +	QMP_PHY_INIT_CFG(QSERDES_COM_CP_CTRL_MODE0, 0x0b),
>> +	QMP_PHY_INIT_CFG(QSERDES_COM_PLL_RCTRL_MODE0, 0x16),
>> +	QMP_PHY_INIT_CFG(QSERDES_COM_PLL_CCTRL_MODE0, 0x28),
>> +	QMP_PHY_INIT_CFG(QSERDES_COM_INTEGLOOP_GAIN0_MODE0, 0x80),
>> +	QMP_PHY_INIT_CFG(QSERDES_COM_INTEGLOOP_GAIN1_MODE0, 0x00),
>> +	QMP_PHY_INIT_CFG(QSERDES_COM_CORECLK_DIV, 0x0a),
>> +	QMP_PHY_INIT_CFG(QSERDES_COM_LOCK_CMP1_MODE0, 0x15),
>> +	QMP_PHY_INIT_CFG(QSERDES_COM_LOCK_CMP2_MODE0, 0x34),
>> +	QMP_PHY_INIT_CFG(QSERDES_COM_LOCK_CMP3_MODE0, 0x00),
>> +	QMP_PHY_INIT_CFG(QSERDES_COM_LOCK_CMP_EN, 0x00),
>> +	QMP_PHY_INIT_CFG(QSERDES_COM_CORE_CLK_EN, 0x00),
>> +	QMP_PHY_INIT_CFG(QSERDES_COM_LOCK_CMP_CFG, 0x00),
>> +	QMP_PHY_INIT_CFG(QSERDES_COM_VCO_TUNE_MAP, 0x00),
>> +	QMP_PHY_INIT_CFG(QSERDES_COM_BG_TIMER, 0x0a),
>> +	QMP_PHY_INIT_CFG(QSERDES_COM_SSC_EN_CENTER, 0x01),
>> +	QMP_PHY_INIT_CFG(QSERDES_COM_SSC_PER1, 0x31),
>> +	QMP_PHY_INIT_CFG(QSERDES_COM_SSC_PER2, 0x01),
>> +	QMP_PHY_INIT_CFG(QSERDES_COM_SSC_ADJ_PER1, 0x00),
>> +	QMP_PHY_INIT_CFG(QSERDES_COM_SSC_ADJ_PER2, 0x00),
>> +	QMP_PHY_INIT_CFG(QSERDES_COM_SSC_STEP_SIZE1, 0xde),
>> +	QMP_PHY_INIT_CFG(QSERDES_COM_SSC_STEP_SIZE2, 0x07),
>> +	QMP_PHY_INIT_CFG(QSERDES_COM_PLL_IVCO, 0x0f),
>> +	QMP_PHY_INIT_CFG(QSERDES_COM_CMN_CONFIG, 0x06),
>> +	QMP_PHY_INIT_CFG(QSERDES_COM_INTEGLOOP_INITVAL, 0x80),
>> +	QMP_PHY_INIT_CFG(QSERDES_COM_BIAS_EN_CTRL_BY_PSM, 0x01),
>> +};
>> +
>> +static const struct qmp_phy_init_tbl qcm2290_usb3_tx_tbl[] = {
>> +	QMP_PHY_INIT_CFG(QSERDES_V3_TX_HIGHZ_DRVR_EN, 0x10),
>> +	QMP_PHY_INIT_CFG(QSERDES_V3_TX_RCV_DETECT_LVL_2, 0x12),
>> +	QMP_PHY_INIT_CFG(QSERDES_V3_TX_LANE_MODE_1, 0xc6),
>> +	QMP_PHY_INIT_CFG(QSERDES_V3_TX_RES_CODE_LANE_OFFSET_TX, 0x00),
>> +	QMP_PHY_INIT_CFG(QSERDES_V3_TX_RES_CODE_LANE_OFFSET_RX, 0x00),
>> +};
>> +
>> +static const struct qmp_phy_init_tbl qcm2290_usb3_rx_tbl[] = {
>> +	QMP_PHY_INIT_CFG(QSERDES_V3_RX_UCDR_FASTLOCK_FO_GAIN, 0x0b),
>> +	QMP_PHY_INIT_CFG(QSERDES_V3_RX_UCDR_PI_CONTROLS, 0x80),
>> +	QMP_PHY_INIT_CFG(QSERDES_V3_RX_UCDR_FASTLOCK_COUNT_LOW, 0x00),
>> +	QMP_PHY_INIT_CFG(QSERDES_V3_RX_UCDR_FASTLOCK_COUNT_HIGH, 0x00),
>> +	QMP_PHY_INIT_CFG(QSERDES_V3_RX_UCDR_FO_GAIN, 0x0a),
>> +	QMP_PHY_INIT_CFG(QSERDES_V3_RX_UCDR_SO_GAIN, 0x06),
>> +	QMP_PHY_INIT_CFG(QSERDES_V3_RX_UCDR_SO_SATURATION_AND_ENABLE, 0x75),
>> +	QMP_PHY_INIT_CFG(QSERDES_V3_RX_RX_EQU_ADAPTOR_CNTRL2, 0x02),
>> +	QMP_PHY_INIT_CFG(QSERDES_V3_RX_RX_EQU_ADAPTOR_CNTRL3, 0x4e),
>> +	QMP_PHY_INIT_CFG(QSERDES_V3_RX_RX_EQU_ADAPTOR_CNTRL4, 0x18),
>> +	QMP_PHY_INIT_CFG(QSERDES_V3_RX_RX_EQ_OFFSET_ADAPTOR_CNTRL1, 0x77),
>> +	QMP_PHY_INIT_CFG(QSERDES_V3_RX_RX_OFFSET_ADAPTOR_CNTRL2, 0x80),
>> +	QMP_PHY_INIT_CFG(QSERDES_V3_RX_VGA_CAL_CNTRL2, 0x0a),
>> +	QMP_PHY_INIT_CFG(QSERDES_V3_RX_SIGDET_CNTRL, 0x03),
>> +	QMP_PHY_INIT_CFG(QSERDES_V3_RX_SIGDET_DEGLITCH_CNTRL, 0x16),
>> +	QMP_PHY_INIT_CFG(QSERDES_V3_RX_SIGDET_ENABLES, 0x00),
>> +	QMP_PHY_INIT_CFG(QSERDES_V3_RX_RX_MODE_00, 0x00),
>> +};
>> +
>> +static const struct qmp_phy_init_tbl qcm2290_usb3_pcs_tbl[] = {
>> +	QMP_PHY_INIT_CFG(QPHY_V3_PCS_TXMGN_V0, 0x9f),
>> +	QMP_PHY_INIT_CFG(QPHY_V3_PCS_TXDEEMPH_M6DB_V0, 0x17),
>> +	QMP_PHY_INIT_CFG(QPHY_V3_PCS_TXDEEMPH_M3P5DB_V0, 0x0f),
>> +	QMP_PHY_INIT_CFG(QPHY_V3_PCS_FLL_CNTRL2, 0x83),
>> +	QMP_PHY_INIT_CFG(QPHY_V3_PCS_FLL_CNTRL1, 0x02),
>> +	QMP_PHY_INIT_CFG(QPHY_V3_PCS_FLL_CNT_VAL_L, 0x09),
>> +	QMP_PHY_INIT_CFG(QPHY_V3_PCS_FLL_CNT_VAL_H_TOL, 0xa2),
>> +	QMP_PHY_INIT_CFG(QPHY_V3_PCS_FLL_MAN_CODE, 0x85),
>> +	QMP_PHY_INIT_CFG(QPHY_V3_PCS_LOCK_DETECT_CONFIG1, 0xd1),
>> +	QMP_PHY_INIT_CFG(QPHY_V3_PCS_LOCK_DETECT_CONFIG2, 0x1f),
>> +	QMP_PHY_INIT_CFG(QPHY_V3_PCS_LOCK_DETECT_CONFIG3, 0x47),
>> +	QMP_PHY_INIT_CFG(QPHY_V3_PCS_RXEQTRAINING_WAIT_TIME, 0x75),
>> +	QMP_PHY_INIT_CFG(QPHY_V3_PCS_RXEQTRAINING_RUN_TIME, 0x13),
>> +	QMP_PHY_INIT_CFG(QPHY_V3_PCS_LFPS_TX_ECSTART_EQTLOCK, 0x86),
>> +	QMP_PHY_INIT_CFG(QPHY_V3_PCS_PWRUP_RESET_DLY_TIME_AUXCLK, 0x04),
>> +	QMP_PHY_INIT_CFG(QPHY_V3_PCS_TSYNC_RSYNC_TIME, 0x44),
>> +	QMP_PHY_INIT_CFG(QPHY_V3_PCS_RCVR_DTCT_DLY_P1U2_L, 0xe7),
>> +	QMP_PHY_INIT_CFG(QPHY_V3_PCS_RCVR_DTCT_DLY_P1U2_H, 0x03),
>> +	QMP_PHY_INIT_CFG(QPHY_V3_PCS_RCVR_DTCT_DLY_U3_L, 0x40),
>> +	QMP_PHY_INIT_CFG(QPHY_V3_PCS_RCVR_DTCT_DLY_U3_H, 0x00),
>> +	QMP_PHY_INIT_CFG(QPHY_V3_PCS_RX_SIGDET_LVL, 0x88),
>> +};
>> +
>> +/* Per-compatible config; add a new instance here to support another SoC */
>> +struct qmp_phy_cfg {
>> +	const struct qmp_usbc_offsets *offsets;
>> +
>> +	const struct qmp_phy_init_tbl *serdes_tbl;
>> +	int serdes_tbl_num;
>> +	const struct qmp_phy_init_tbl *tx_tbl;
>> +	int tx_tbl_num;
>> +	const struct qmp_phy_init_tbl *rx_tbl;
>> +	int rx_tbl_num;
>> +	const struct qmp_phy_init_tbl *pcs_tbl;
>> +	int pcs_tbl_num;
>> +
>> +	/* clock names fetched by clk_get_by_name(); "pipe" is fetched separately */
>> +	const char * const *clk_list;
>> +	int num_clks;
>> +
>> +	const char * const *vreg_list;
>> +	int num_vregs;
>> +};
>> +
>> +static const char * const shikra_usb3_clk_l[] = {
>> +	"cfg_ahb", "ref", "aux",
>> +};
>> +
>> +static const struct qmp_phy_cfg shikra_usb3phy_cfg = {
>> +	.offsets	= &qmp_usbc_offsets_v3_qcm2290,
>> +	.serdes_tbl	= qcm2290_usb3_serdes_tbl,
>> +	.serdes_tbl_num	= ARRAY_SIZE(qcm2290_usb3_serdes_tbl),
>> +	.tx_tbl		= qcm2290_usb3_tx_tbl,
>> +	.tx_tbl_num	= ARRAY_SIZE(qcm2290_usb3_tx_tbl),
>> +	.rx_tbl		= qcm2290_usb3_rx_tbl,
>> +	.rx_tbl_num	= ARRAY_SIZE(qcm2290_usb3_rx_tbl),
>> +	.pcs_tbl	= qcm2290_usb3_pcs_tbl,
>> +	.pcs_tbl_num	= ARRAY_SIZE(qcm2290_usb3_pcs_tbl),
>> +	.clk_list	= shikra_usb3_clk_l,
>> +	.num_clks	= ARRAY_SIZE(shikra_usb3_clk_l),
>> +	.vreg_list	= NULL,
> Linux enables vdda-phy and vdda-pll supplies for Shikra (qmp_phy_qcs615_vreg_l) and
> shikra-iqs-evk.dts wires them up. Why aren't they enabled here? Relying on the previous
> boot stage to leave them on isn't robust.

Since the RPM regulator framework is not yet supported in U-Boot, 
enabling .vreg_list would currently cause probe failures. I've kept it 
NULL for now, and we can enable regulator support once the RPM framework 
is implemented. Rest of the comments will be addressed in v8.

Thanks,
Aswin

>> +	.num_vregs	= 0,
>> +};
>> +
>> +static const char * const talos_usb3_clk_l[] = {
>> +	"aux", "ref", "cfg_ahb",
>> +};
>> +
>> +static const char * const talos_usb3_vreg_l[] = {
>> +	"vdda-phy-supply", "vdda-pll-supply",
>> +};
>> +
>> +static const struct qmp_phy_cfg talos_usb3phy_cfg = {
> This isn't used anywhere and causes a -Wunused-const-variable build warning with
> qcom_defconfig. Drop it, and add it along with the QCS615 compatible once it's actually needed.
>
> -Sumit
>
