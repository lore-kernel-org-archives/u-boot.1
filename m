Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7030606A32D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 13:27:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=O2+ajcHw;
	dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=nhU+S1DR
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7434282159;
	Fri, 18 Dec 2026 13:27:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pOpWJDpXQ2mt; Fri, 18 Dec 2026 13:27:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4088B8222D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797600447;
	b=IomYQG/FyKW9jV0NokeqRgJGiZ4WTQ6on1xYnoJ+xlqXbXzFZ7I/4FetK6eJ7JKqz9lX
	 I9iLaoJAvKVnJFsF7nZMJHKLICr6qyacNisp3rrgjU6uv8Na60hZkXNMkbYlXcfllGt7Z
	 aLZIuDs8mT5hujv8vfaNOzVyPKnSKPaYsvsKYTVvmIYDuyTNQZOBBg5qXIsvJbHNHCYIK
	 6KN66gULF6sYnsU5nx8MFZVGgogRUps2FNWNbubLAJnmpdSHKA2zorhxQIncUNLIquwag
	 OsjjtpfiEdAxe/AwlIV9QkRfDw4mpbVmrb/RAAyCMzCNBOONa3sr3xbs2Un502RF7Jw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797600447;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=0cpfg84WeBPmcr9Fbw7i+P2+d1fWKNPxIE558RGssxg=;
	b=Fm9CQzKyOPt06E8NCMTonUr+jo0OWhp6wSULOX/hHHeFAZI5zBo1zTTvW2aqWcZ4k8iZ
	 nDfORpXIHbKXozuPKkKUCT8Ha+7sS9MFs9NS1wVXGwyx1UiytGbp7wB09J8DyXH8tDM4/
	 r4+Wvf/FLGfBcjS/awWOV+HSaB6pCaopia0/M3DjArdv4+oKg3RVCqVZ+WPXjzGjMIqMW
	 dmE4IhQQ2k7DjDDwBTX8+XXGjk8cWUcgYBZCFbHnLM0NELLkKsQCn+slqZe0jFlXmF5cN
	 7z8Jk5nOGTrVB5MvMxLOEyIiHKZTp5OAXsRrLZPD6yKYxHBT3czfZ28eezo70gsdUdA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=nhU+S1DR;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797600447;
	bh=0cpfg84WeBPmcr9Fbw7i+P2+d1fWKNPxIE558RGssxg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=O2+ajcHw7CROhGuFEdtFYCoDKM4qks3P9o9PUMOxqhU1mjWrxlFw85gpAy9zrP7dI
	 YSVbIq/RK0fu4UlFHmBsphv1UC0NbJPxIvh2c2Oz9OKrnlK58/+mrM/Yl9nJjbY1Mm
	 JMwEsQuJ5590LH0EevxAZfbFDfUdooppcGYNv//thQIK3JFH0jW1CEgWVrMxrd8izz
	 q1XPGIDdc3l6hIgsZUdXirMOIIafk9XxyPuhMGneZZrB7eZ6DOGM1kRZ1aTiHLlvEL
	 uZu5D2G7allXMGzagmSu8XqL6yvVDsHf9D9Ts0PwmrbAxaD2I7R2THSLNdQcTi+Lo1
	 ExT4XhFr/ZGEw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4088B8222D;
	Fri, 18 Dec 2026 13:27:27 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 08A27169
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 10:12:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id EE3F581F95
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 10:12:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6VfswsWvDr7k for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 10:12:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8923A81F81
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=185.125.188.123
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.125.188.123;
 helo=smtp-relay-internal-1.canonical.com;
 envelope-from=aristo.chen@canonical.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=canonical.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (4096-bit key,
 unprotected) header.d=canonical.com header.i=@canonical.com
 header.a=rsa-sha256 header.s=20251003 header.b=nhU+S1DR
Received: from smtp-relay-internal-1.canonical.com
 (smtp-relay-internal-1.canonical.com [185.125.188.123])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 8923A81F81
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 10:12:07 +0000 (UTC)
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com
 [209.85.214.200])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id 6F86D3FC52
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 10:12:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20251003; t=1797588725;
 bh=0cpfg84WeBPmcr9Fbw7i+P2+d1fWKNPxIE558RGssxg=;
 h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
 MIME-Version;
 b=nhU+S1DRh1t5UPKq2VR7XMwfjjPNHOVj2FezT+7+oIZ1WxW3m86A23d6h3/iJFxtC
 5ZqqcZAKgJjEyiK6lGpnIk6snTNqTWMpVK+FsKYP0kQzGs4OzzZyYEXvQy47n2dXGg
 Vcc2PeninNsCQ0geRb9SnVsVNLhICEmjsdTpTOnlm3ZYmokEmcu+7Ly+4M7hnDkfsB
 mgKqKTGfkwqSOnykvKbRZqLOMbX+WYpMAUOJ5CJWBjJvMWXaacDZdUp6I20KD068U1
 oKY00k/AXq+MaAPO/VjOJhFFxzuPILz5G18NJ+mYY50BeqigRVcMamzhOuWTyPMKnz
 KMsuJKCGsCqCg9ifvt8xzgGAv7Q+x0YLM0ZlovykFxx8NI7LD2wuhn64KATC+h+ZmE
 iQYg0c/krWmBqC4cASU/GxzAzsSGlO55ciR9gg0L5BFZUFkFdRZxVjAWh0x80PNiLf
 Rb2b6L7Qmb1e6bvzJvnteMkiCbwlnifRYYdNTto9aYgLfsknm1KJoCMJiM5MjLQjUZ
 ilYyUHeVi+7fyPge2D8EZETV9FRg/9JGGNdo9yfaEJm2zqjhf12PUShkjC7yidbuw5
 kMRgUR+aepzweo18KuVbxbaER3yxDH5VEp07MgFIO+jaZoMor7V3Vp2sEFAYJnAwxO
 pYAuGyxwjQcp/mf5HHfp0wVM=
Received: by mail-pl1-f200.google.com with SMTP id
 d9443c01a7336-2f03a137f6aso18145485ad.3
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 02:12:05 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797588724; x=1798193524;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=0cpfg84WeBPmcr9Fbw7i+P2+d1fWKNPxIE558RGssxg=;
 b=jw49KMn2KyjCx9eel4j9Zu8Gexpu6fz1BSHM3fwtmd2tTb1hf+SBnR+TEOUAGlRQTv
 z80Ch+jG1S2mD7dkTHq/pmKlJBf4aiC5pUKC6d2x7d8sZP8HHwDQ1Mvc7lCtaV/adv12
 ctac3B7CD/0vKZ9QnMFfmspXoXBlJr1HUFh07qZqxADJFUsfRN3cqa87aLYF0PeOeoK7
 5MQjTW9so5YDgBciHH6pm7MMVMSQ76AYPttBpZ4uHqrblVu04bUW4+bKo1/g14P0KxqS
 Yx4mXzkEVGKmylOrfttHy3jiNATo0cL5FI+qF3ndqjwWT1KsUf0A2ZRNmjwc/YkuZWC/
 +uyA==
X-Gm-Message-State: AB4q+uHqJM5JQHB8nmsxG8nsX/Ntq6gt0+/mTKzWQHn1h8oUBW0yKNPc
 yi/mH2F6XW2WiCDn4JIW61z8C2Nuiuv9RmZBwKTLwT6J0fmRkfTGKXOFNXYBvMhyO0vWAxpKMGt
 hhyAmneOjT4VV1jzorQkdIwwvLDXIUeelXyXM8HsdITVobc08oVYQuh0893x1N0i7GzP+gp/bwT
 3D9LpRWA/XPtrB3nUIvw==
X-Gm-Gg: AZFdTZcCEKqGI8sL80NT4AQfj9gcfyKWHNuCxI5viYCPxcYmAgDTuz8c7drlFya6DIl
 opmVOxUT7sFhgVs/rYZtod4mq5CKuusI5hD7XPO4llshRsBOf/EqzEA0dHDuj8Xjwz6WMiQi/n2
 yNmoCAJ7NTGxv3lqGGXVmb7HRxi9Ya9vKF7tN8YkQ08xK25S1NZbtTwVr9ra0RzDgFPQlCrfM5b
 3Y8fYGgw3K9qlCnZOGLXBt9Mei88IuSzpROXCTmHnCtlHtfQ9jgH93o36Xua8F+F6qHSwb9LMwn
 vVx0iVuuXrvwAO8FZ037nsdRbKfg+dLlnNU3Ga+C/D8sFc+Sscw9S8FCsr15jPa9LMkY+l+iks2
 Mv6S1Nrdog/P8eO8yACJcnA5rVnmJlp9lNakYDqCkm08FvTEIhRMzUcxzU7Mgh1MTTUARBbI5p1
 43QmZ54WeZboPtaAxgDqbZF2fprl6SC2uQwDlG4sbA0Sj7xFhFZRO3s2x8I+5pQ0E2oD6l1QqA
X-Received: by 2002:a17:902:fc86:b0:2f1:950d:f7d1 with SMTP id
 d9443c01a7336-2f548723c0fmr46123845ad.0.1797588723725; 
 Fri, 18 Dec 2026 02:12:03 -0800 (PST)
X-Received: by 2002:a17:902:fc86:b0:2f1:950d:f7d1 with SMTP id
 d9443c01a7336-2f548723c0fmr46123545ad.0.1797588723238; 
 Fri, 18 Dec 2026 02:12:03 -0800 (PST)
Received: from noble-uboot.lxd
 (2001-b011-3808-bd64-43f6-694b-1c71-8a2c.dynamic-ip6.hinet.net.
 [2001:b011:3808:bd64:43f6:694b:1c71:8a2c])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f509a59c3esm92884525ad.35.2026.12.18.02.12.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 02:12:02 -0800 (PST)
From: Aristo Chen <aristo.chen@canonical.com>
To: u-boot@lists.u-boot-project.org,
	Rasmus Villemoes <ravi@prevas.dk>
Cc: Tom Rini <trini@konsulko.com>
Subject: Re: [PATCH v1 0/3] slre: keep the compiler within the code array
Date: Fri, 18 Dec 2026 10:09:49 +0000
Message-ID: <20261218100949.872167-1-aristo.chen@canonical.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <87y09pbk9n.fsf@prevas.dk>
References: <20261214105815.720604-1-aristo.chen@canonical.com>
 <87y09pbk9n.fsf@prevas.dk>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Fri, 18 Dec 2026 13:27:23 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-15.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Rasmus,

On Wed, Dec 16, 2026 at 6:19 PM Rasmus Villemoes <ravi@prevas.dk> wrote:
>
> Thanks for finding and fixing this. I quickly skimmed the patches and
> they look good.

Thanks for looking at them.

> > The series does not make the compiler stop at the first error,
>
> I do wonder if we shouldn't do that. Since ->str_err is sticky, we know
> we will eventually fail, so why not stop as soon as the loop detects
> that is set? Something as simple as
>
> diff --git a/lib/slre.c b/lib/slre.c
> index 117815a6d60..e0a58ab3473 100644
> --- a/lib/slre.c
> +++ b/lib/slre.c
> @@ -428,7 +428,7 @@ slre_compile(struct slre *r, const char *re)
>         emit(r, OPEN);  /* This will capture what matches full RE */
>         emit(r, 0);
>
> -       while (*re != '\0')
> +       while (r->err_str != NULL && *re != '\0')
>                 compile(r, &re);
>
>         if (r->code[2] == BRANCH)

This one needs "== NULL": err_str is NULL when the loop starts, so as
written compile() is never called.

> might be worthwhile to avoid at least some cases of the guts of
> compile() ending up operating on a weird state. Or perhaps we should
> spell it
>
> diff --git a/lib/slre.c b/lib/slre.c
> index 117815a6d60..e84db6640d4 100644
> --- a/lib/slre.c
> +++ b/lib/slre.c
> @@ -428,8 +428,11 @@ slre_compile(struct slre *r, const char *re)
>         emit(r, OPEN);  /* This will capture what matches full RE */
>         emit(r, 0);
>
> -       while (*re != '\0')
> +       while (*re != '\0') {
>                 compile(r, &re);
> +               if (r->err_str != NULL)
> +                       goto out;
> +       }
>
>         if (r->code[2] == BRANCH)
>                 fixup_branch(r, 4);
> @@ -438,6 +441,7 @@ slre_compile(struct slre *r, const char *re)
>         emit(r, 0);
>         emit(r, END);
>
> +out:
>         return (r->err_str == NULL ? 1 : 0);
>  }

Yes, let's do that. I have added it to v2 as a new patch 4, in this
second spelling, with a "return 0" where you have the goto.

It does more than I expected. Apart from reaching a NUL, compile()
returns to this loop in two cases only, a ')' with no '(' and a '(' that
is not closed, and it has set an error in both. So the check ends two
things:

- For the ')' the loop never ended, since compile() leaves the pointer
  at the ')'. That is the case I named at the end of the cover letter.
  "setexpr foo sub 'a)' X abc" now prints "Unbalanced brackets".

- For the '(' compile() has stepped over the terminator, and the loop
  went on with whatever follows the regex. In 300 runs of
  "setexpr foo sub '(a' X abc" on sandbox, 272 printed "No closing
  bracket", 22 printed "No closing ']' bracket" and 6 had not returned
  after 8 seconds. With the check it always prints "No closing bracket".

I took the second spelling because of the three bytes that
slre_compile() adds at the end. With the first they are still added
after an error, and when code[] is full that replaces the message with
"RE is too long (code overflow)".

compile() itself still runs to the end of the regex, or to a ')', after
an error. I have left that alone: stopping there needs more care, since
the '(' case would then report "No closing bracket" in place of the
first error. It also still reads past the terminator in two cases, a
'(' that is not closed inside another group and a regex that ends in a
backslash. The commit message of patch 4 says so, and I have left both
for separate patches.

> We still need your patches that detect these extra error conditions, of
> course.

They are unchanged in v2.

Best regards,
Aristo
