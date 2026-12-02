Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EEF1606A322
	for <u-boot@archiver.kernel.org>; Wed,  2 Dec 2026 23:25:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=iCseb30r;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=OTVk9S2y
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3DEF886B1C;
	Wed,  2 Dec 2026 23:25:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id U-hkuoFAJOME; Wed,  2 Dec 2026 23:25:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8CD7986B09
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796253926;
	b=lcgp+zz8BsdFh+LcuTJeEc2Lu1SyErBHixqpdkdAKGAg76P7pPQ5frQ88lLnKPGW686Y
	 g6iBfSDa2n6gRKF10OE0siluSM/nMoxhBigtbUD6j7etHX6ZqojtPKmNpTkuHm8y+OJ9R
	 OE9m8fFm9cwTrm6BnIsxvJp+KynpBilF6aVc/P+vg+86+MUnwjRtIfPClwL3ZDP7k1k6N
	 NpZcq47YYLSERManx8nYsze0lmuiTxBJYZCuujuQ1SNyTbuCcHqRDAgBeZMNVi4wI7vNN
	 h14aBFgZxaIljzsBE/OHfOROna9sGUcAwrmVVjDVlrCGqks7+CgGxBt5SIYNcLHWSIg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796253926;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=9hbNBwwUC61pYz6KAi8kTiDggqvR47mUE8qlFnNbBxA=;
	b=kbTRcnxfcXWzR1wRtzAv+DBCKZrdtOfAR9kpNeQu7/Cm0QykmpPzVVFKSNHhsHZA40Wu
	 hbSWyvGhfIvHxF7cs+KlJn20pB6B7tZSPnqbaWIeADycY9PsnW/HUX61f6gzDgHJCRJlF
	 3wRyJe7E+D/F+hjwdnbg1xCt45z+gOCHCt4hbufItGztp9DNb7ypnXPG298tQoye4ZA5F
	 muAERqH0BjSec/7jUU3pEGz4TdPCedxTamHk/imiAnuYqX6JbEP+EISTtnPNQ2BLqFI6V
	 mG4UsUXyeTyTPYuh7bc/levdwZE1cMVPy7+mhG04TGrsTrtXcJTt7uJYLwugyuGXWZQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796253926;
	bh=9hbNBwwUC61pYz6KAi8kTiDggqvR47mUE8qlFnNbBxA=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=iCseb30rmWHi0GaeR4W4VK8hb/H7BE6/7z5bbAA8cE0XjN5Cb1cIwwdkHYxFbGu8F
	 WV7hYW88+WgCOzggKhXwUkY4B5J5vYSj+jLpYfrO04wJDdgyEofZQWe9viDcufjccs
	 6tT+RJFuVESRAV3+pVMbnatsGu76uk7/99y4HtuCcZ6XEmRyJhCnekZoSmvwmHe7Ji
	 0XZ7mtX2KHZvDJLwNJhKnebPoXYT9NXmXcL0+5Jv2leA4vcYTYwxrq7aPol10rYTdZ
	 0BA3qY/GB1vf/K4U0pukyKJVywPQ4DD13D/K/D+02Q5z5Jeuu3C0Yd1XAI2Owr+kr3
	 P//OkjAsZJXHg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8CD7986B09;
	Wed,  2 Dec 2026 23:25:26 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id A76002C7
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 23:25:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 8DA6F50BAE
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 23:25:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0eSORoEiZE0d for <u-boot@lists.u-boot-project.org>;
 Wed,  2 Dec 2026 23:25:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E65F350BA7
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c2e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c2e; helo=mail-oo1-xc2e.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=OTVk9S2y
Received: from mail-oo1-xc2e.google.com (mail-oo1-xc2e.google.com
 [IPv6:2607:f8b0:4864:20::c2e])
 by smtp4.osuosl.org (Postfix) with ESMTPS id E65F350BA7
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 23:25:24 +0000 (UTC)
Received: by mail-oo1-xc2e.google.com with SMTP id
 006d021491bc7-71b47eede22so8101433eaf.2
 for <u-boot@lists.u-boot-project.org>; Wed, 02 Dec 2026 15:25:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796253923; x=1796858723;
 darn=lists.u-boot-project.org; 
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=9hbNBwwUC61pYz6KAi8kTiDggqvR47mUE8qlFnNbBxA=;
 b=OTVk9S2ynVr7iTjDosoG3iHTAY0WT1Mn5MnjLinYzMCuwc/O9E6tyD0UbZm1Brb+zM
 I5YycD7rHbtxV+PxT2zbY8PrxgilbvfLKKme8pJZgy3YQ9s+jWcUAyenCRbnWx8jswRa
 3n9NaTDf4bdewZ63p6xuVlFsGXi92Bp9rfXMPgC0Hgxifq0qhVqufDSrGe3mI4SUpmmB
 CxmirxmPW4Zu8ED2/C85qWn/FxQh82YN64C3FOgLmgc78lbrhebU0UXICZHKKtMUo967
 iJMILz6TSHz1cWErg8rPjWwhQ8/GsmaMP7dL0cUZw34iDOe8ybTVZqXsDxg9S5FsjSV0
 4W3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796253923; x=1796858723;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=9hbNBwwUC61pYz6KAi8kTiDggqvR47mUE8qlFnNbBxA=;
 b=NEQDy7dLRMhL8uaOaH/Bh5PWFDz/+MPq9rtmjMB3XlNm7u6gu3tS1nhdECjuWPuAo6
 ukVrPTm0aI4zng4hAE6xJgmg280adSvMTqnrlN4RhvNhmmGc5beI75ECLAB31D2LlUZE
 z3qCIE0xEtUaZx27xWJJ41QYfgUMekrC17kNoDWAgweKqPNKbvKfEJbsz/9IANlxTa8G
 iBD+YqOpNsK2IvKKLFAFLOIaOgQQjhBIOvnN1ctDaGsRmYemTnnEY3c2Z8xnLWllwhBn
 CCv/TSoh/gE8plHI52rmdVdqSmnWyLlkm4w5Gc1w4URm+U50usuxPit0mJpbbE/A0FE9
 kXUg==
X-Gm-Message-State: APuU4Z81/KcGr8yCZrBELH7Fz0lDpvqowLY6cznuVzNXMKdV5MrJ9dM1
 qZPxgqqQdOYb6iqNDyIeA1/m/z4C8mKDBYXeSKaO9peWuiXDQnqkqZYPRO9X2G21j1g=
X-Gm-Gg: AZFdTZd+9kUYfI6qWW/PY1CgmEEtsKXLqvtIjMUsodnmKRlk6bXTCdT076/6EDhwkE0
 PTh+v3XqLbJBbVqbKySkn6z6xbLpy0SX+Nc5vjYdcl2rrXiLcQibblOwwPAw0hBGK6+K70yj6h1
 zgbg3/fP9HOwEYgv/cSbkq1QsgRSSyHNj1KOHryquvDDemyIEADk/PS9UrUjHJ2CpKBGlzEdUDn
 +B3jKoKagB94tLz1DBqToHF45pp4mgE900YxtglM9dkSimHXe1l4dj+eS6F1ieLYeB0iN9m82g4
 HmNfnYzZ2zaB+HQf2dKzzVYJH/Hu76SunkqIxqzGy6HUd/0k1Hrbme3PIDlBieSZ1CMZzG3aVDg
 ZWJbCUYxL7Z94+IaX3TwAkNKXb1v3CXBZyOG/jCoSJo+PJJulk0i7QIUYxAaMKOPQnIs4jaTkXd
 mRRDNNde3UxMUu+1tFoGCcRFA/y8Ceag1nfvZi8YedRMLS7tN63C4ljkK1+/eCswsK37PbNLP54
 CSNyRnjF8drKnPS/YCmth0CyCZYsfneOFwWN5MXh8SK6j+gb3YZ/qMSGfqXCj5uCHkDF+POQbuy
 D0tbi5aK4g93hrXjh6d7yHYjG7Bi7EzljDu4fILewP2xPLbICttTrV4=
X-Received: by 2002:a05:6820:230e:b0:71a:ff41:9a1 with SMTP id
 006d021491bc7-71b395bc6c7mr32658550eaf.88.1796253923108; 
 Wed, 02 Dec 2026 15:25:23 -0800 (PST)
Received: from [127.0.1.1] ([2600:8803:e7e4:500:9b38:c71b:5132:7e3d])
 by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71bbfc14667sm7624654eaf.5.2026.12.02.15.25.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 15:25:21 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 15/15] test: Ensure ext4 file system is truly clean
 on creation
From: David Lechner <dlechner@baylibre.com>
To: Andrew Goodbody <andrew.goodbody@linaro.org>
Cc: u-boot@lists.u-boot-project.org, 
 Kory Maincent <kory.maincent@bootlin.com>, 
 Linus Walleij <linusw@kernel.org>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Tom Rini <trini@konsulko.com>, Anshul Dalal <anshuld@ti.com>, 
 Alexey Charkov <alchark@flipper.net>, 
 Heinrich Schuchardt <xypron.glpk@gmx.de>, 
 Mattijs Korpershoek <mkorpershoek@kernel.org>, 
 Carlo Caione <ccaione@baylibre.com>, Yao Zi <me@ziyao.cc>, 
 Michal Simek <michal.simek@amd.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>, Marek Vasut <marex@nabladev.com>, 
 David Lechner <dlechner@baylibre.com>
In-Reply-To: <20261116-qcheck_fix-v3-15-b6cf7e96944b@linaro.org>
References: <20261116-qcheck_fix-v3-0-b6cf7e96944b@linaro.org>
 <20261116-qcheck_fix-v3-15-b6cf7e96944b@linaro.org>
Date: Wed, 02 Dec 2026 17:25:06 -0600
Message-Id: <179625390691.3586051.939584829745538145.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1149; i=dlechner@baylibre.com; 
 h=from:subject:message-id;
 bh=lduQbtBdnyHo6jhHxZeytLEqo2JOxDVH9emWQ4XVJQA=; 
 b=owEBhAF7/pANAwAKAcLMIAH/AY/AAcsmYgBrEKjZFpR7pl56AFWGccrJ8Xe4l49n8U3HKMMvu
 NzyGfHovP6JAUoEAAEKADQWIQTsGNmeYg6D1pzYaJjCzCAB/wGPwAUCaxCo2RYcZGxlY2huZXJA
 YmF5bGlicmUuY29tAAoJEMLMIAH/AY/AHOEH+QHvbfDtv3BvgcqwrUj6SI/xQbytGTFuFGXDSNA
 YgS4e7KgQiMa4Qan9KGRMnhi1MHAtwnKTjhu7lj5bS9cEbzK6hLQA7qbE5DEsNv2/1XIluqXwTE
 7sNPJv/GQaJBAPb5rlojuo5pOuUKA7AVK5BF/INRSd1Mj739w5HFvSJ3DITJUi/+g4z1wa7b1YM
 ABuQXq3sdNVrA3n2P8gn8Z+u0EQ2z//vFOlu+e0Xo8kuwI3eKQODTg5le9TDjVbhDfdXBv+nPoh
 aWOq0Q/zWey03ufVZw17JGDo9UpeADyhddMljdl2ktY+J4Ko/0k/eZfhxssP/PpcIOYTQydeNIV
 Jixk=
X-Developer-Key: i=dlechner@baylibre.com; a=openpgp;
 fpr=8A73D82A6A1F509907F373881F8AF88C82F77C03
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Force a run of fsck on the newly created ext4 file system to remove the
> orphaned file that is present despite being marked clean. If this is not
> done the integrity tests will fail as they will detect the presence of
> this orphaned file.
> 
> Signed-off-by: Andrew Goodbody <andrew.goodbody@linaro.org>
> ---
>  test/py/tests/fs_helper.py | 4 ++++
>  1 file changed, 4 insertions(+)
>
> diff --git a/test/py/tests/fs_helper.py b/test/py/tests/fs_helper.py
> index e3824b2c1fd..48b047aeefd 100644
> --- a/test/py/tests/fs_helper.py
> +++ b/test/py/tests/fs_helper.py
> @@ -250,6 +250,10 @@ def mk_fs(config, fs_type, size, prefix, src_dir=None, fs_img=None, quiet=False)
>                                        shell=True).decode()
>              if 'metadata_csum' in sb_content:
>                  check_call(f'tune2fs -O ^metadata_csum {fs_img}', shell=True)
> +            # Cannot use check_call here as it will return an exit code of 1

Should we check the return of call() `not in (0, 1)` and raise an error if it
is? Otherwise other errors could be silently ignored.

-- 
David Lechner <dlechner@baylibre.com>
