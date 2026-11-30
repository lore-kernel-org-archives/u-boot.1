Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E899606A33E
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 17:38:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=uOsdf04d;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=V4EMHkdJ
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9438B80E32;
	Mon, 30 Nov 2026 17:38:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yua2YShmGoN2; Mon, 30 Nov 2026 17:38:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D481D80E17
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796060283;
	b=UzOWxtY08L0qiHnz0rlwGkkOzmoGds7jl4glCSmT/TJppBo1rzHE9Iy98bSEZa8In3FZ
	 O28XWstFqeKWTL9ga+3PSXauwThMcYV6nZLVDS2EyhMBhnOn/fkvKqDYyxRro5hG5VbZU
	 tvHzq60gUQ+jyW9HFuzU2xU6GMqYT36P5HlncIMk+4ORQs0Vc1BS1k2Z5L96YfQfVJBbh
	 nCBZsWPudifAYv8Sev524MEWaXEwFGjKvPLl4TlUn7jRIc5X4vKhKyEWRoG4mPriPE/OS
	 QcvPxGqsEmRnQa5XNqIX5tD9fABNMHaNarqPREQWxNlPj2uHifpREhDbeIzaZTXkZoA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796060283;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=zSHz2kymhiunOwc74S+L4OgfulrkDw2sCZFzpVmRpK4=;
	b=e+t+HkagmSfoqhsvSQ8iurLk8M4h4nTlEQHdbp7z9uYHffrOlEvRExt5CPJzSgcIwWxd
	 qmwdDH1wjWxn87Njk+vCpsIedX5w5ffrYLl39uNWcHGRAEVpjY6xwsWg7pWbD2Hi/hhl5
	 N7GrtRcip604AByzsbERJzNWSuZJI7bpvYlHWrvBvFxJl2allmzvWtE/NpKELVwfJSLlV
	 UF0s7yv7USWrxGYy4DCVYJATyYS/cAaNVgZM+6/6YzW4t+BDLrTG97bSILwlIdisAhyb0
	 3Y7I86Y7Tq90sBkuLy62B9W7Xy08Etz7ZDm3JBIst90rLgXox/VRkHspIdB6wB1intQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796060283;
	bh=zSHz2kymhiunOwc74S+L4OgfulrkDw2sCZFzpVmRpK4=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=uOsdf04dVIT8yjoxx6SlNPaLYNUW2MNH/eU6gB6dIdJofX5AB4x8qNgnddwlAMN8u
	 JBUzXZYZ1Wc4VBzMBnl/q55OvwQkGJDlm1RMasZ67srv5cDUgdc3BX29QTC58a57gW
	 SjXj4t/lK7PE8719JcY1f1nhO63qfXhLbyT8V/cfkjJZXoPRFm59X5x1VkBrMWXv0f
	 SfGvzYKpg8WI/yYVQQvyQq+Ih6DoE65yNtS0p/+bgMjyREb9orkjAjEL8DdP2Zajdt
	 GGDW4/++X5K3QIxzI5zNUvWERCBa6HMYeK4aAFyTD/kXWDog2brl6rFJmNdaQjfyve
	 6tuZsfFczLdvQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D481D80E17;
	Mon, 30 Nov 2026 17:38:02 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 760FD49D
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 17:38:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 5C15B40680
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 17:38:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FXhWLe7GpFn7 for <u-boot@lists.u-boot-project.org>;
 Mon, 30 Nov 2026 17:38:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9D23040672
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::2e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::2e; helo=mail-oa1-x2e.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=V4EMHkdJ
Received: from mail-oa1-x2e.google.com (mail-oa1-x2e.google.com
 [IPv6:2001:4860:4864:20::2e])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 9D23040672
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 17:37:58 +0000 (UTC)
Received: by mail-oa1-x2e.google.com with SMTP id
 586e51a60fabf-4cde21f3efcso2802848fac.3
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 09:37:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1796060277; x=1796665077;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=zSHz2kymhiunOwc74S+L4OgfulrkDw2sCZFzpVmRpK4=;
 b=V4EMHkdJ+jRgCthfOEg87sTFC0hfnSKR1R+uoRhaZLRJiBxQb9qo22tno5TzsIf5QX
 HReuHwSxgSIbwhgHnb06zQKIK6DMoJzZTTJP41oS4jw8vP9caUzcE596vrlLAgpGDX1c
 4BTpJI6NrXHqXgNk7Uwf++hy1dPUN2ndTBRNU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796060277; x=1796665077;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=zSHz2kymhiunOwc74S+L4OgfulrkDw2sCZFzpVmRpK4=;
 b=rUeqcNg+7AuNr4f+dnIa0+aI47uYirsLBqZWZc+VFPH5GmVkGsT9a/2TAza1IS2RET
 72zwZpM3svci/Gavj/TNr7tK8eKOjOtmofOX5OghvAr24KB0103DVgDz3/Goox9sQD/1
 +bgXxMbUzb/qN5tZDTkqeSWF58h/M0kI6bYWccIyTmbdKpiu+p2l06dcqS1f1ER4UhXo
 xqj9YkaetPy77QI2mgRu/SImjIG3R99bN8tZ7XAgOJWFsRaZDhvrbqI5aLaFQ0yMbB8B
 DEqKSICN1n1gWeugMCRVBmvJQyhYNfmzekCcMFIpVw+U4dloq6l7iFneCbTGaR+ADu4T
 jODA==
X-Gm-Message-State: APuU4Z8GxCtmpiV9FpxaIGRKP9OnROxL3eu84iIsH8pi9E72gQ1IaDBt
 5+t7l63rxPKKB4QpntVM5V2ExnTv75RZ6P4rJ54v9+YF1yNux/TIaHxtyfgQ7SUsU/Y=
X-Gm-Gg: AZFdTZelhuPLvF3rYo4bPWdzUO2gXNYVyq/cv9hMQHtDdMlEneFxESr6ze47V6echHq
 uAEfhjtI334EFQKkiCI+0hL5zCnIYWLzUo4SoRBXE7e+VUr8UaWKA37mBANsrDoUeTAUfNGO5yF
 4ERXaWJMnF8gAX4lAMcKqpZZBDhnWep0wmmxXa8olwnt9+PF3gVAjQn3zfncD+OcWXWYjrESsHg
 b21QN0yaY0qpd4MRAXJGDJfcekfN9VkYdYkp820qjQ3HWpXM1hYQKhRQXDB8bOgaytCSYOYSUw2
 8BQY16gdwEzgAMGz6M7Jv7gXnBrn6ZvkLlYVB3JbUx/Ypo9ny3/Uzc5h7k9AtsY1MWPqi/GRf1w
 dA5xW/n33xoT583bi3WiR+JI+yNw5z3FuLQhFNGjdzn/k0sSb2vMjGekCCnnNdi6h+BZT8Ryghd
 CYFy2M76LxvzrIWkes7jte0sylNYO/ut9Y6ejlDV6Ny7b7CRjnj3EX8Loum5bLrzenLGta9JXKi
 YpujZ6zti0vKitUHE5zcakzXklHuZWzQsMC9xrdA+9Ykz9WqdTK8YfkSXPFmlVhWajHc0aRC5TK
 4Z1cG7G8o+20jGJ1jo+BV23j/GU85Xhjgt/ZCvQ83ZX+K/Xi2kEN9YN52W9CBU9MsDq8YsdpP/o
 ocB4aDZy6aSI8FUGN7WoTENNLG1tPulyhDxwCsctKP3YqbboR/CN9pHDVlopywx5jJnFL7Ts81U
 3WEip+cAU9jwX9J6ZhasYBAo8cuqu6MA==
X-Received: by 2002:a05:6808:1925:b0:539:c292:8b04 with SMTP id
 5614622812f47-57a07d12f6cmr40341278b6e.8.1796060277004; 
 Mon, 30 Nov 2026 09:37:57 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 5614622812f47-57a35655a5bsm25545519b6e.13.2026.11.30.09.37.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 09:37:56 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: u-boot@lists.u-boot-project.org, Marek Vasut <marek.vasut+usb@mailbox.org>
Cc: Fabrice Gasnier <fabrice.gasnier@foss.st.com>, 
 Hung-Chun Tseng <alan.tseng.cs@gmail.com>, 
 Mehmet Fide <mehmet.fide@screeningeagle.com>
In-Reply-To: <20261128204149.159935-1-marek.vasut+usb@mailbox.org>
References: <20261128204149.159935-1-marek.vasut+usb@mailbox.org>
Subject: Re: [PULL] u-boot-usb/main
Message-Id: <179606027614.699483.13181297734939270810.b4-ty@konsulko.com>
Date: Mon, 30 Nov 2026 11:37:56 -0600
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 28 Nov 2026 21:40:19 +0100, Marek Vasut wrote:

> One i.MX6 USB fix, one USB onboard hub regulator fix, and
> two USB onboard hub device support commits.
> 
> The following changes since commit 40bafcab3bea0511eb3925da2f0fdc1df9758e3d:
> 
>   Azure: Move Qualcomm boards out of aarch64 catch all builds (2026-11-27 10:52:43 -0600)
> 
> are available in the Git repository at:
> 
> [...]

Merged into u-boot/main, thanks!

-- 
Tom


