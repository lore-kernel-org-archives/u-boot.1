Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17CD1606A683
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 15:27:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=T0lfT9j2;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=mYDVT0Af
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id B01566072B;
	Tue, 29 Dec 2026 15:27:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pbivohUTHPyX; Tue, 29 Dec 2026 15:27:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org D21316072C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798558070;
	b=EkocdgMu85GPnAZR0qPzDXl3Tvdaze/8Zp+IhFgW/PqYJPgbbXRcqTNxgtBGVWFGd3iY
	 YTZRMivZgKBMOmI96lMwE4P/gnXa+SwzZS/hzLZB3iL1kt9ELSY6IyBF4EUNLp4AgNDhV
	 6B+3b1x5dw5Z6jmGDbsKctxmi+1lWPzl/xchCsT/Wem4uP0ZYwX2YrR5ckl2j4PbdxAvd
	 fax3wIuymu8sbG6v/a7E19uMSVc8PMLqe6SEPSlad1Q+Td+G1IHGv5lmdH7TwAXJvga38
	 U06b1N7IhkBqhDt5uCoS+6eLT5mgtTjLj1BQs5XORSq239Mg/F99Q/0mxgRn8/G2DEw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798558070;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=acGYvUIDrff6ZqB4l3ZZZwrk2L3V2xYOOiDdUF/t1z4=;
	b=qp6VxZtHedBodrS1VTti/s5smU3THjtYyEeFDjxfskZ21rqgz33Mc56PQBmgnb318VPi
	 EaHhg79cNfGByZPvGbQU0Ms6kHflQuhEj85ePAGibrTKHRrIZtK1QHgFjh47axGNQ3bb/
	 8xSojfDQrQb5BTZ+Lb34ORemKuSoXZ49JUpX7xYJqJtlwuaqQLWvU1R5YsqAVKz+ZedkS
	 QiThjtrmmxULZ9z0Bysn7v6koHRiFsSJFgKz6oebOSfASfTNUQdI/Oj85tXFmSb0FliMC
	 cL3VQW3dSkytUZGIInMrvlDe7MuF6V2Zhk6QY4WMMtWAnxq+Y6bKjGbbkaUOv9QpFfA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=konsulko.com;
	dkim=pass header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=mYDVT0Af;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798558070;
	bh=acGYvUIDrff6ZqB4l3ZZZwrk2L3V2xYOOiDdUF/t1z4=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=T0lfT9j2FMlIPWY6yNO1ZUSQXUaABrEmgf0T9Tp0Y2dYPYx9ZTonzko6v60dzp+G0
	 w7LKWqxz70/GtXulbToJsH1WSEepqPdbQM7N6s18EGfuUHFVHtO7PHbXI9+a9gUND/
	 nvJE8bAHXkSUd64gvrNmqxNAaf7buAe0nx8V9yKhSJswCRZ9XaRyOnNj4E9V7MV1H7
	 pbpZ+kBx0D/Ovpsa7LDT0Vi7dZnSssvWEe5iJyjvsa6MWCG2S2UmqPBJLTgQw1XlGW
	 vTG3WJFrzvl73f2/xgwmphFAqOIgY7kMY80Q20oe0aSRmTECXj81zQ2/KbjH5LpDcj
	 ssobkMrrEsCZg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D21316072C;
	Tue, 29 Dec 2026 15:27:49 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id EAB069D5
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 15:27:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id D099D6070D
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 15:27:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1lIyjC2X-n3H for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 15:27:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 0DDD9606ED
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c35"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c35; helo=mail-oo1-xc35.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com
 header.a=rsa-sha256 header.s=google header.b=mYDVT0Af
Received: from mail-oo1-xc35.google.com (mail-oo1-xc35.google.com
 [IPv6:2607:f8b0:4864:20::c35])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 0DDD9606ED
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 15:27:42 +0000 (UTC)
Received: by mail-oo1-xc35.google.com with SMTP id
 006d021491bc7-71ec031ae62so3461580eaf.0
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 07:27:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1798558062; x=1799162862;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=acGYvUIDrff6ZqB4l3ZZZwrk2L3V2xYOOiDdUF/t1z4=;
 b=mYDVT0AfXdYYICjn/q8WXQoB9OF2jLqhtNDzXkvH+AEAqRysGkryiBamGDXrvKuQ1h
 SBeSQXhgleo/KeHo0pDh8hyDofIOevy7wRlAgIQrZvewgnYkTCMCvt+tdS0P5tU+J/X4
 3s+XaUL9L6KhQYfDEnh3Iq/MlagOtuejRJJQs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798558062; x=1799162862;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=acGYvUIDrff6ZqB4l3ZZZwrk2L3V2xYOOiDdUF/t1z4=;
 b=zR7U2QhCs6pbMQ9I1qWsuom/cfWYoEBwglirQLMd9GnVk47pzBmgt1wmn+JGUPB3xi
 OXQYBHH42CrFK3/n4Kair+pH/xpsaLCYrIKJReDOsJmqXbiDvJwg0pRFllfRhugoTQqA
 xwWTctKeyI9N6PWJqypahgn1jeaqaMMnK8MpvqVSBr2zQH4JZXqd68+SAYDZIQzxPp+Z
 qco8hsFacwZ4AcEqn730Hy4GoPMWoKTCuApSlMkSPpOzhPVrjMBUEDX1F29l+xS9/igS
 bxvM0poWc24smY6+fWda1XFNdIEZ/xhV4NBVqCv8n4KPV3+fBF6torhGbuvRne7Wmamy
 5jsw==
X-Gm-Message-State: AB4q+uE0utA1UX6eRlWIcCZLNhEq4gidgY0PfJL/7EtNJzywBjy+CU1+
 2zYSS0mCs8FhlKm8vB0c+xsa9ZFwxz8ACy4tcPvCF87K1Rv3aiV1LnWCvS5QMZGZRIU=
X-Gm-Gg: AZFdTZfl78+9j3PV79ISuHotTVQuN1Z1bXs2x1vkNF/FTf1MCaebpUsmJ8sc1dof67+
 fSIs/UBjbL3lMiJDFh4z5QLWFwCRfHPh3AuDdcgHyaZwyI0od4w4iaBprWcnbDh0CxsgpsAJBKR
 ypvruyicU9BxlNyB0MQeE3D+aBAlwSB1kHzRSxUvcGZz52naIwG2nvUp9/J1mxMwHFizCSTmSII
 bRACrDvxStNgXqV5OFXjxUJY1TX61v5ArLg1pOnmXwImZzoFKuHBm57HIIrx7Jeec+LYJEAKZyi
 s1x+Q0S/mSb1q5JpDsjI8MBKDfjLdfVCPdlDs+oQD/bOenSFp8EfkpHmT6KTNdOyI/xZEBmpS9e
 aBCECD10LCtJ/HAqaOlMkh6rqQDutNqjLaAG707B2e4kyfyM+AjoFGo/MuBHZp4Xw2NJSZi26ag
 ybzn3vgnM9F1F4skDja/wLfS7Py0kTVl/TdZxa2n8B2MUtq42YzZekqkvH05f3CgTJyBjMMDFsy
 xf3aMxQVtjC9bmrXs1qPatqLglBbNTMA+dkb97pFAeUwJ+PSRfqRmoEUPU2tl8La4h52REUUBEH
 zWkDId6QdymXpCEtF1DAvAqo9xVsh14AKC71hKTvn1yTFJuYDiZHGIRdHMcaVln7aEKF+ecpQo6
 GLqifVpbsFxZZZ4AkLF2MZMKnMFlk8/FlUQ8e94W+4nZCdIgMDgtRzaODvTkVYwEN8i4snB9cv4
 nOuSXo0xtxLYc+RGDZ8teED+Y8IXHilE2mGi/XrTueOi1cOllh7Ao=
X-Received: by 2002:a05:6820:60c:b0:735:5e48:bff8 with SMTP id
 006d021491bc7-73ac79c2b81mr18902440eaf.77.1798558061707; 
 Tue, 29 Dec 2026 07:27:41 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 006d021491bc7-72e6b8164fcsm23129774eaf.13.2026.12.29.07.27.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 07:27:41 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: u-boot@lists.u-boot-project.org, Shi Liang <dolphine1209@gmail.com>
Cc: quic_varada@quicinc.com
In-Reply-To: <20261214035058.343102-1-dolphine1209@gmail.com>
References: <20261214035058.343102-1-dolphine1209@gmail.com>
Subject: Re: [PATCH v2] cmd: blk: fix silent LBA truncation on 32-bit platforms
Message-Id: <179855806116.3959964.3097355487340090395.b4-ty@konsulko.com>
Date: Tue, 29 Dec 2026 09:27:41 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.14.0
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 13 Dec 2026 22:50:58 -0500, Shi Liang wrote:

> The generic block commands use hextoul() to parse the starting
> LBA. On 32-bit platforms, this silently truncates LBAs above
> 0xffffffff even when CONFIG_SYS_64BIT_LBA is enabled.
> 
> An operation can therefore report success at the wrong address.
> Reads may return incorrect data, and writes or erases may corrupt
> unrelated blocks.
> 
> [...]

Applied to u-boot/next, thanks!

[1/1] cmd: blk: fix silent LBA truncation on 32-bit platforms
      commit: f75a2c26aa198223bdfcb37712a729684627a64a
-- 
Tom


