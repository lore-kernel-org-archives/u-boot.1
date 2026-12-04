Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67B51606A322
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 16:11:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=MuNLoT4C;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=s5coS3tt
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 436E785F7D;
	Fri,  4 Dec 2026 16:11:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jDaIQyMINFaX; Fri,  4 Dec 2026 16:11:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8C7F686059
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796400708;
	b=fY+cB+8X2pmLfbGicFgE7S0c6QOWUnOZZzjDIR7H13GVytWeOTRgHpfgRs4RfsD4cDRV
	 9NvwoBEzl84r4N9nbxCnA7XtHnuRI67t3fo5m39usUExaNhzFy5LMfoTKdT/wo4lMgpIt
	 pSuBibIRZ9Er6/NZSb36ecxC9tYpFHxC3QG1ZsOVR39YAvjvUMNWuOL2LuK1meuPxzI4M
	 Spbw7WlWe7VcMgmCdJUaNv+iypG3HZqjcJQZX7y/j9nZXljdHVkMOcxTdJkuq9GzmAPb7
	 dpuChQPRsbkf9Osdz/XwbabxZe/yvVl5gg/BqcmZ8H+62lpWJJpe+PnrN7SdZBo1g3w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796400708;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=6ezJ0Q0OdTv4QBGJF0KrKA2HHSD5rzJ3rgW2zwDr9fo=;
	b=Nx/nQRTmGSw7n/K23O1Nu2ifntGfXOmN0OQMZ+4y/C9G85yaWcKugufchWlsu3WY6CH3
	 fmC3/y7V7jpvFTk5kVQ/rsawiBenn3IEJROVllXZgkCw99sTLC5AnbpZ0LsITkUHG5k0a
	 D2+jBLlzS2obbktydvy4CAavOHGw5wkWuM9YsfNkjYGS0bp5AHlZo35rYqCXnHFmbXbDy
	 gJ4G0CT8g3VP3jsauThfqaSe7O7Y5Vk6mNbkRh7304TCQs1i60ItBnKUiX/UZIrUV+G1K
	 vDu3f518ilpnYFSc7QTqI+FRjb7zWm8yrGd8i/KhjUpEx2E4+C4sE/HuZMMjkNa/igw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796400708;
	bh=6ezJ0Q0OdTv4QBGJF0KrKA2HHSD5rzJ3rgW2zwDr9fo=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=MuNLoT4Cf1V4sjpyoe5/Cajlz/2ckFP3quUX2gjWjJ6UKnVHHFcTmO8rl03vjnDio
	 +Oy9LyrfftlqCDMq2QgzxKn50Pe84tDN5zxsvpX3pDnXpRvjEoC4k2wLfD30LLnSMm
	 FHU8DdHXK/AEajvZToPA5a2477UTj4AL9s7j1KtvyID4LA2qXEU5Z51V77Qp82kJ+5
	 46yODSu+W6VwQGlqJpwIG9ZWpQFNZuLFptkmo1bzd2r3E4vd3pP9udGItBPyqgDaAr
	 vraUSZUVy90dqtNuPDT7q8Jj4qfcUX0K9GWKzrBXwZJCKz6Cmbt5auTzxBoj2Y//Yb
	 huFin3QGSxQJA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8C7F686059;
	Fri,  4 Dec 2026 16:11:48 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 499FC158
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 16:11:45 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 3A50640C4D
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 16:11:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GDS6hwPJ51E4 for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 16:11:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 869D440A45
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::32a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::32a; helo=mail-ot1-x32a.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=s5coS3tt
Received: from mail-ot1-x32a.google.com (mail-ot1-x32a.google.com
 [IPv6:2607:f8b0:4864:20::32a])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 869D440A45
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 16:11:41 +0000 (UTC)
Received: by mail-ot1-x32a.google.com with SMTP id
 46e09a7af769-86288992de5so919723a34.1
 for <u-boot@lists.u-boot-project.org>; Fri, 04 Dec 2026 08:11:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1796400700; x=1797005500;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=6ezJ0Q0OdTv4QBGJF0KrKA2HHSD5rzJ3rgW2zwDr9fo=;
 b=s5coS3ttkOPv61LKyCuFV/K4w5lEkteLSJbD8MioRenTXce0umELnDtpOMyyb0BB4B
 QEpqerkm0U28ZWHcvTqa5kR4OwNSfq9ASEACnEp1TkqdNqIa++bgiA7lqjfKwCI+XL0a
 +zX/sCit+Y0uvXep/EZ0X+nwIfjHqcw6FwPbs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796400700; x=1797005500;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=6ezJ0Q0OdTv4QBGJF0KrKA2HHSD5rzJ3rgW2zwDr9fo=;
 b=Dui4bX0q+eV6+eA8Mm2CsV+fqV1zqybwmSz0zC0iOjhki/qyXdI2VOXq0/atrga0td
 sgGUc8hLanBDtnYoWMgli6HUlFRVz9Haqkx3j9U9wevQ/LQxbySebMUEhcFy1PnfKyFe
 fwgti66+qxWdd235oX2MQoO0ev/wPd8f7ts971TDbH+tsDCkiW7A94wfOWMUGq3ubQ7c
 OAVYrwlNZAnP7q2rkxfoTqoa+x0w9qTnBS4u4NoQOB35hIFVTucpYszh+h09Pq7fUSun
 B3w0b0SUkwYZQIhc4fiYk1Wo95gPlrpK2xc2Cvnl/uFGREU8KGy0OcjUe+i/fQNg0ldH
 0sAQ==
X-Gm-Message-State: APuU4Z+m1xn7G0Ld2r4J+Ig9QPMSIoAi0qlxHeqOZGktl2A32vhLEoY9
 iN5k83/yMG9mzSNOJiM0/Dg3x9wjUiJl7Ha+JDiq2sO21wT6CJvXCDZYq0Nf2Urk2xQUrIG0UtO
 ck4OCNpkHunTJ
X-Gm-Gg: AZFdTZep/Tk29DKWv9RnKM7i33IoP6sqsYtCwcM+MpyUkrXNsRaH+Bdjp0cFqD/Shg6
 kwDscUEHMaDT36e24Uf7eiYcyjZp84Hw5VmIqwbHT3CuoxKbctM765CFNN1+UsjJKJpPdbhiwDw
 YAfat09cn4c79PMER1z89KnKmsNMmSPNihj54wfPiBRdvTLFnOWfg+de7BuJ6z7xGS7n/E0FZtJ
 9meUE6uVEwu3Rh2METW+4JRTrooPsacNfctxraAagV+63RpjBBazgTInVHyG7TFHbUEWryTpGsm
 I7gnOmGeWRcVxlq3CBh801ZCGvccsU8956Gf/0eZw2yHUQtUdAgQaLme6H8B4MYg8NHO9iaH366
 TG6xnzzeOMKIKp//CayQ1VBMTZvSjtnDC6HimiU2PbkTwDkQqFkarRv7SbmFgRMq3h2mhp+D/LE
 oUG5x3LFGgkXG9taf14T6VljjW727MgPtKWDDwcaxuJlLxcYC/oTGcb7+bYea9+qxHJRse7OLjK
 /FzaLe+jmPmNA4luN/NXSYtVH3AiFYNbVSxGc3bIBDa/OF2/M4Ori4/tiRlCZ2DFR1S1aM+WdDI
 E5izl8G9XukBRL5Nq+FNdDf6mZ2F7M0TZlc0Jmb59QYzIlwka9OrhcXA/9Ij+NMU0ejC/T8vBoF
 K/5jlAKCx43MiFUuhmUb5TPIDNRZDRj/kgaNwj0blStAAse5qvBypmxcHf6xb91r9vl1NyzBvAi
 nXe8KVa/egN93HcDBurWsgR9HALwTa3A==
X-Received: by 2002:a05:6830:71a8:b0:862:b733:c7a1 with SMTP id
 46e09a7af769-863ec113239mr4778454a34.14.1796400700145; 
 Fri, 04 Dec 2026 08:11:40 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-863f8313e75sm2444079a34.18.2026.12.04.08.11.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 08:11:39 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: u-boot@lists.u-boot-project.org, 
 Josef Schlehofer <pepe.schlehofer@gmail.com>
Cc: Stefan Roese <stefan.roese@mailbox.org>, Bin Meng <bmeng.cn@gmail.com>
In-Reply-To: <20261128235937.98715-1-pepe.schlehofer@gmail.com>
References: <20261128235937.98715-1-pepe.schlehofer@gmail.com>
Subject: Re: [PATCH] Makefile: Find KWD_CONFIG_FILE with $(wildcard)
Message-Id: <179640069937.2132058.14463586784401288194.b4-ty@konsulko.com>
Date: Fri, 04 Dec 2026 10:11:39 -0600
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 29 Nov 2026 00:59:37 +0100, Josef Schlehofer wrote:

> Building u-boot.kwb or u-boot-with-spl.kwb on macOS fails in mkimage:
> 
>   Could not open input file -n
> 
> Using echo -n in $(shell) is not portable. On macOS, /bin/sh
> prints -n, causing mkimage to treat "-n" as the KWB configuration
> filename and the real configuration path as the output image.
> mkimage truncates that file before failing. For configurations in
> the source tree, it is a tracked file.
> 
> [...]

Applied to u-boot/main, thanks!

[1/1] Makefile: Find KWD_CONFIG_FILE with $(wildcard)
      commit: 7c5f84b3d65a5d9df9e48ef75e452282cb59e0e7
-- 
Tom


