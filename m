Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6F14606A687
	for <u-boot@archiver.kernel.org>; Fri,  1 Jan 2027 18:13:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=mJiRvu+U;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=tmQ/iu8I
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id BFF1980C36;
	Fri,  1 Jan 2027 18:13:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VCIFLvVavYZJ; Fri,  1 Jan 2027 18:13:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org E0A6880C17
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798827228;
	b=lLbBn/J/shSAbKgFHlA/crqMp4NShLtt8iknCzDwgHQkirbpZV1rNG0nRmJCtx0KXeeY
	 AR1/wVmllHL84PdPwazr4IXHALyFg+Hmlteka46si0aXgDW/Dy0NEP+PdyIXs0nNW6BdU
	 GAkS8yRGJ2U2K1jqpsUxIHBdnSX4y+vjHCLj5beJfzP5IIPfq+1ERUgSZOFWbRVyCFtgu
	 JZRqcqSBdt492jV6niAraqxrP/Q/WVX2JruV3n/PVb7NrlCWkvNa4FWkl6zoSeLc+XXV8
	 Orh2Ywlwu0caPJblHMzC/eREhgAa7K7UhkFirGpLKeF4itgIPl2ezmHiiSUfHnEdATA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798827228;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:In-Reply-To:References:Subject:Message-Id:
	 Date:MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=DJeUMIKx+BYcOVxFtITvOgorCKLzC+2ASn42G2OAi50=;
	b=TW95Q0USHLK9PhXx3MMQYs5UW2iG/CA0J0FPS6Ktz4ABPEXNIvUi8BUMwpOKTAr5njTZ
	 EgZ/ed5jaIIhb9Yxk/vMShpZnS4O+L2jKiHWH9JU+YfmQWEjitzrVsVigZ3eUZ6lAcLy2
	 dONRiOknIEGxupIRouoKeqpyVeoQ1slXy1odz2B8GkCr2j1gnoP7rqD9aImaSKsUGrgme
	 OkNF22xvgKodQYin3bLxx9VgNj9ZP+UEh6pj12ETpbMbP31UbkjKBppqHKNAgsZ7cyMJ3
	 mBqltPy0UBkgpP27JtjDMExsHQd4iFR4YR5ysCYrbS21P9FDy0l2M6OF4l/1ROgXSAA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798827228;
	bh=DJeUMIKx+BYcOVxFtITvOgorCKLzC+2ASn42G2OAi50=;
	h=From:To:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=mJiRvu+UK0jUjzAlNkYVgGilaoXdhxbpQhAhxlieFGJ4UKL4WaxmqUAqxCYRNIE6v
	 KfZ5iLuzLU46AojTd3vPrWJsCIfTeilSyG0jd08KiMKPB0mgldiYuBq1n/GD1h/yK9
	 np7l3+r6UrGSvoBOpWZfoFdx1Oo4XyXFWla+kJllPo5pX8IU5Eb3kRRM7fWIHFUJJj
	 CCj2Rf9mlOApX34t1C1XJF+AA4iOwZRjNQsdEw3vuXMx3DDAQzbFpflFgs1wIDQ+j7
	 8nAZQlUtoVGci1lbNktqLGh68wzG58Uw+wEymb8n/rOpcrzhPXqUaIBKUHLmQdozJx
	 y4wUtMrjkbUyw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E0A6880C17;
	Fri,  1 Jan 2027 18:13:47 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 5147C106
 for <u-boot@lists.u-boot-project.org>; Fri,  1 Jan 2027 18:13:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 379DF40177
 for <u-boot@lists.u-boot-project.org>; Fri,  1 Jan 2027 18:13:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Fj73FmZDpQhl for <u-boot@lists.u-boot-project.org>;
 Fri,  1 Jan 2027 18:13:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 5750C40076
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::334"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::334; helo=mail-ot1-x334.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=tmQ/iu8I
Received: from mail-ot1-x334.google.com (mail-ot1-x334.google.com
 [IPv6:2607:f8b0:4864:20::334])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 5750C40076
 for <u-boot@lists.u-boot-project.org>; Fri,  1 Jan 2027 18:13:43 +0000 (UTC)
Received: by mail-ot1-x334.google.com with SMTP id
 46e09a7af769-8665dbe1d36so5827953a34.1
 for <u-boot@lists.u-boot-project.org>; Fri, 01 Jan 2027 10:13:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1798827222; x=1799432022;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=DJeUMIKx+BYcOVxFtITvOgorCKLzC+2ASn42G2OAi50=;
 b=tmQ/iu8IT6zdliwCGERxrqPa+YaWjJzX/pRdk3OQV6Uq5dhScf6T/6PF7CJa5QUa+A
 j0AUxgiyrn7vdlKNmL10i+7Qu2u0Y9uomz6ClkBD2yvj/E0vWf4f5Y0NgJwtl1EvDR7O
 0kS/x3j+WTHoes3ngSiFmc5ZgqgrdzwvPr8KE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798827222; x=1799432022;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:to:from:x-gm-gg:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=DJeUMIKx+BYcOVxFtITvOgorCKLzC+2ASn42G2OAi50=;
 b=s1zcWdgKdiNactrxGyQoKirTXpaSTr6MWyMKZfp/fXaLhL7m6wyEvE5oQ4HRu0+Pxu
 rA5Vomq/7I0JPlhZ1f6Dy4lx99b+jdUebfX7gRKB84ycLEEToVxa40v+MOBaDwnZkpOS
 v1aCaVpeBJf/tY142VxAdIo8iJA58nVIHP7bJ/kaSQhEYWZJBIChu3SoS8arLrDlxQU5
 Hz04II37VS7j6o836HYiluFOk+R6o6CG5/UXCSc4fx32HhaJa1Osq6d3IZTqSudlYX6Z
 EuJhQUIOpIrqfYLL31HMdie2pWBXcH+yoyD8p23KHgLeqK+9QLqleX8eypCbisis4OPE
 TM6Q==
X-Gm-Message-State: AB4q+uH9BuyTPrITi5IH/T5m9y4TE73gXXFsLjg2G91jELX4vCGNcFw1
 2LB+K3qJlg++tNUz7l0W+J09KiTooZ1/YWagH/eqcfiEztGJqySnj4BYcmGPE0jHZTU=
X-Gm-Gg: AZFdTZc1QXzA5Vi0i+dsL47cNu/Yjj48rUOxUMyFoo9iR+qZuDqrc5V18x12T5pLat6
 A2od49TULDZm2F2gOZjgKp7l00ULNroqEvdnxC76SmLq4lXdpS0F524mQz18vAibj4v4obG2tVE
 5rh0k92AS7MNzjXHVzPhmpIVFwSsdWJqAwPOoR8hKJgMBT7uXgFod3pdEOMXDv2/Par6gS91tyg
 tjMHXzN+JpztZrDIhA1czh11rzaG3UNJVdPIYtLwJ1+rv25MXulk4Mng1VDgYdZiwxXDMmlEoEO
 6FaM9J3vTOvBNYXgeK3+1c6VAQJLqYNdMZTDNQmkzUCjNwC0Z23aILY+eQqRLiFDpoRO6zGi8Re
 jled4W2KFGs6eMDxDOklLvrktRxu4YGuDTqni5wTjh5BVh7ROCPOwtztL6uzY+6cwUHZWlSx2Ne
 B6kyHW6opL7QEcdcUaCAYECkPJ7QHpAmdP4wlayRuRWZXSyvgnRZJY/NECT+MuNo8nfUZV6OJqm
 0aMj9ISrmVvQtLXcUeKiJJqeH9cTdkYKEP1f8yVKR5hIigPE7ZowMTKUNYSAV10lOS2o3XLfmqB
 l3WdSJ0+Wu4cOvIr2NaYadn7wbOP7M4r1pnHfZmGiMnZClpFfVQy7KFJ3mY5iuWrdWaam7iDEhl
 cjZYwEHDOzf/lYnfqgPLw5goHbMZFwdARp/suXA/RVAF1DGbmzrHz/WdtUQaOzqEOFpsMvGI7AS
 m6Nl/boUaGOE/7BN8hQJzvaGOnAx2OUayWtMrnXxqvrtIqsKl9bCA=
X-Received: by 2002:a05:6830:268f:b0:866:70d1:b931 with SMTP id
 46e09a7af769-86683fd9117mr28775615a34.8.1798827222342; 
 Fri, 01 Jan 2027 10:13:42 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8664cfffe76sm39335878a34.3.2027.01.01.10.13.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 01 Jan 2027 10:13:41 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: u-boot@lists.u-boot-project.org, 
 Marek Vasut <marek.vasut+renesas@mailbox.org>
In-Reply-To: <20261231185902.303941-1-marek.vasut+renesas@mailbox.org>
References: <20261231185902.303941-1-marek.vasut+renesas@mailbox.org>
Subject: Re: [PULL] u-boot-sh/next
Message-Id: <179882722140.749545.4673705377155456564.b4-ty@konsulko.com>
Date: Fri, 01 Jan 2027 12:13:41 -0600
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 31 Dec 2026 19:58:52 +0100, Marek Vasut wrote:

> The following changes since commit 4e1287c78c94482dd492405e7cce71df8aeeafde:
> 
>   Merge patch series "expo: Add menu section headers, wrap-around and colour control" (2026-12-30 15:09:07 -0600)
> 
> are available in the Git repository at:
> 
>   https://git.u-boot-project.org/u-boot/custodians/u-boot-sh.git next
> 
> [...]

Merged into u-boot/next, thanks!

-- 
Tom


