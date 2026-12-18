Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88034606A32E
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 13:50:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=R6xhuYf/;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=VqS/tZx+
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6505C82253;
	Fri, 18 Dec 2026 13:50:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hslOGOlC5Bzp; Fri, 18 Dec 2026 13:50:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 65464822C9
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797601804;
	b=A8k99Wwv27Nan/W3CD5fjiLruFJ8J3ObVTN7cszBBoepbndx9AXyCoI//x7QdTmZN2g6
	 yF8VuFUlqN6MdQjs9QE3TS0jl0Cxy+bN9dmjv6xQYxXHEb+RxOR0sIB/KiX+QrxcbmP5C
	 Y8UniwAHcjF4B4tbsm5QenBlBSvSUAm/Sh89Hr+rT3K8/Hm4EtJCagNwP7hsAEhkFGlVQ
	 nk3dbiwvGtFC+t1PVLW2O1/5Vz4tFterzlwbe7xRer/36i3GZ/o/4GUtkBXKUgDQzHTpi
	 j2ogRcOP+QYTQka6Xz1usxq8KSztr8J7vg3YTU6F7FytwT433wlvWdKmnRLBT+6Lwlw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797601804;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=aAMRq9Bo9TRvSBow8ppNzmcvqLoa95sinSwDYf4/I0o=;
	b=dCh4dG1yat8Q6P0YrUIpyQAZSFBLgBgzdc5W3FfFOKCIXSGfDR8eOCQ15olbc405i/We
	 Y+AHnqccywcV3j9wqOM3p9Z/o6LfSXDWgYhldsZ0EV3E2ISsrKQ3gV+cJFuBRD9Lf5wpR
	 mj6m20DQ6NPjwc5/Mk2x+d7Js3GLgMx98b4tAs7iq4bO1LelmoLTMja/jfXYkX5dLsJCs
	 IL5FN7U9CF6VRj9Hmp7uLUrd6D3knX1Zz5+K13hw0i0wx9FX2iHkeXsLUwtgzUaas2qtd
	 QYwjwgBNbymTQueKyacOXrt7F8eMoHSp8VhWZjAekHMadftsNcv3p8KiCNsFX29qwUg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797601804;
	bh=aAMRq9Bo9TRvSBow8ppNzmcvqLoa95sinSwDYf4/I0o=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=R6xhuYf/vZgioMytWMCH5svQ19VpED9MZaXLabwtGNet/ml/Kj0oBOTjfN9EmgAPS
	 DBiRUPbEBGops0ha/evCDKjTSFGKhXWzHstWt7hSu5cyn6i2Ew2EKmiOqwJIRAYMim
	 jHTcLaeFN8yoh5sG4wHRy9mvrJVWs4SYDc98XIfukGO47NogpcW+HWXMGgmYoG+JXT
	 PuaB8ZnutqGGcihXubree8yZRcwn+nIP+ed4P+uzXUavtchAnN5SoDfsVlZ7ILoMNv
	 k4rSUm8tI/I6COZHaZNwu1aM/EC+2piHbMCadbyYmxlaxZD1u/xY/fYKJK3QKA7SBJ
	 HBxw1RCAkd5Ug==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 65464822C9;
	Fri, 18 Dec 2026 13:50:04 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 923E41A6
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 13:50:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 8F84040FA8
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 13:50:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vDn_Wm5Duirr for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 13:50:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 905BD40C6E
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::b12f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::b12f; helo=mail-yx1-xb12f.google.com;
 envelope-from=glaroque@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=VqS/tZx+
Received: from mail-yx1-xb12f.google.com (mail-yx1-xb12f.google.com
 [IPv6:2607:f8b0:4864:20::b12f])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 905BD40C6E
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 13:49:59 +0000 (UTC)
Received: by mail-yx1-xb12f.google.com with SMTP id
 956f58d0204a3-67da564d9f2so1682407d50.1
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 05:49:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797601799; x=1798206599;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=aAMRq9Bo9TRvSBow8ppNzmcvqLoa95sinSwDYf4/I0o=;
 b=VqS/tZx+g50dWp1UGdqh8RUZ7HlXBBvXHGYs/6rCDiWOHgnb9WjxZTKRKwfuLjIxSZ
 A/1ntrusYb74buIIZcj9pUjYVMMYqezn3UxnGBQWP7MeNaQJS5DsY3geXl5j59Lxlbym
 5hS40XO74xo2gDYvltTmR//XO26+JaHneDGmTFOSXujj627b1MIr+uFT/JRV5/aWLVX4
 va1gYMMrAyugKscQAcOpJ0lKi7JUy3k7lPx9knGDR7baj58nL3j2nNdaKKDXBwp9w6A+
 AIIPZuk1ZOmfCtuCH7xn9X+DyEo9GYVWrL1hImNm4faDy2UaW3i9lWoZCnSJt6cHaQx1
 sTkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797601799; x=1798206599;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=aAMRq9Bo9TRvSBow8ppNzmcvqLoa95sinSwDYf4/I0o=;
 b=lOeeb+ll9DeWaNKzfuke19+1A0MfFYjHhDZIop0H7wPiB0NhFgCn50i/iogskieA+i
 +7H33AlQ630iNtPoyHJ8GMceEg/+MSSmf9/mJcPAUUpjXYUN/qOBxs6+IGjM++KMjwjs
 LTA/DHYzfLVFmQtP0zZbxFH94tCyBZhrUY/Gx06XgfafIhXNy2a83ljPQuxEyCmtCfqR
 FkuVYW23QlpEbirav4rp/ONZok6TjCJFcE8bzEKcs4E04c5EOlmCkIKD7BJXkGIPMPP+
 l1r4OMGQ/xahEQR5IKGjyPnY2dxbygGLH17X6FC6XCLd841uTnvFX5k9Hd4S7qBCRlHy
 cutg==
X-Forwarded-Encrypted: i=1;
 AL+hErFfkxtdzt+UW1ZYnpiSMlmPPkyQGRlL+9/mtLX+RnVN19sYJOjB1vKSR0JpvDIHMkMCeNkieog=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uGhgIJ8rq4RSy4Q+Y2wD0QpNFmislu4shMpeCGdLD1Zqf9micXy
 pEuRbDZdyf72XIEbMZOzfzDXZcaIAq8r/FnY5zINqW/19XbHGIz+BWequd+B5Z2VPpM=
X-Gm-Gg: AZFdTZfmGoFj1ddkJAUP9W3TP6kBnMkLnYJdb5VgcaminV30kqW/Mnx3ynBql0TRhk3
 hjWRRyW7FjjgsGAwEA6502Cu1xDzN9gS+oGgVqljF3FWpou8AjUeVq6TrABrnaxrVoVzn5VJUaS
 IXlcq6VZalH3i6fSdVY6937Yo1Nha4VVlp6wg2aIUvAAjHlrc/c+nZ2T4hGNnX6q+aVwdifJADU
 7eNxJC+/CKgKehcYo8Zv1uYL+w/u40IqVNt6YY8pfIiV309dC9XOZECdpv0qVB8F0YXfna9FI/U
 Ntn5WSbrLrFLOKnuW6hCxfAR/YjcCVIiK5kPgvVofVDfOx2QTBoAMf4he0B9Jf7ShIgFRNCXIaA
 mX7QDBCwq8PEiGgQ/B+ntKKZmpXj45vIZj6hxD8rW3PivvoP2WSQbz2ct35e3DuI5c4qENmiFYX
 eNi1gUodn9mL5aTlFIMNZiox6TTXwNYAT7Clmz1m7Rj559wrj3clB2wfB+N93S5ZX+yKbuq+HQb
 AD74DzVR3ThCiWwDdrzYoLD/70k/OP0ocIrgzQhINUP9tEKLJrND1ycnDqp+LrV0mE+rPRw1v1f
 jijGcLOnX0dREupzQSf1Luz1bFHpNCu7yhXxGMWosWILZoPlBCg7NUwPzO3QjREsxl0JBi3ayPm
 1pxUc406HLJIY07x5QBqu5pCkf8E+
X-Received: by 2002:a05:690e:1201:b0:67c:2a61:ac23 with SMTP id
 956f58d0204a3-680bd4a6c64mr2284791d50.33.1797601798490; 
 Fri, 18 Dec 2026 05:49:58 -0800 (PST)
Received: from ?IPV6:2a01:e0a:e50:3860::642d:5bda?
 ([2a01:e0a:e50:3860::642d:5bda]) by smtp.gmail.com with ESMTPSA id
 956f58d0204a3-68095260350sm4495984d50.1.2026.12.18.05.49.55
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 18 Dec 2026 05:49:57 -0800 (PST)
Message-ID: <bf0c6098-6c97-4b95-bc2f-a1fe211babdc@baylibre.com>
Date: Fri, 18 Dec 2026 14:49:54 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 5/7] buildman: read the commit list without patman
To: Quentin Schulz <quentin.schulz@cherry.de>, u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Michal Simek <michal.simek@amd.com>,
 Alper Nebi Yasak <alpernebiyasak@gmail.com>,
 James Hilliard <james.hilliard1@gmail.com>, Moteen Shah <m-shah@ti.com>,
 Anshul Dalal <anshuld@ti.com>, Alexey Charkov <alchark@flipper.net>,
 Johan Jonker <jbx6244@gmail.com>, Neil Armstrong
 <neil.armstrong@linaro.org>, Peter Robinson <pbrobinson@gmail.com>
References: <20261214-remove-patman-v2-0-6b57f86e3c0f@baylibre.com>
 <20261214-remove-patman-v2-5-6b57f86e3c0f@baylibre.com>
 <e97922b0-f0fc-428c-a40b-99e23fa325bb@cherry.de>
Content-Language: fr
From: Guillaume La Roque <glaroque@baylibre.com>
In-Reply-To: <e97922b0-f0fc-428c-a40b-99e23fa325bb@cherry.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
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
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,


Le 15/12/2026 à 11:56, Quentin Schulz a écrit :
> Hi Guillaume,
>
> On 12/14/26 8:48 PM, Guillaume La Roque wrote:
>> buildman only needs the hash and subject of each commit, but runs
>> patman's commit parser to get them. Ask git for '%H %s' instead, so
>> that buildman no longer needs tools/patman or patch-manager.
>>
>
> Can you please reorder patch 2 before this one here, I was about to 
> complain that we are missing tests for patch 2, but code from patch 2 
> will be exercised here and it makes it easier to see the relation if 
> they are close to one another in the series (and in the git history).

i will do.


>
>> Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
>> ---
>>   tools/buildman/control.py     |  91 +++++++++++++++++------------
>>   tools/buildman/func_test.py   | 130 
>> +++++-------------------------------------
>>   tools/buildman/pyproject.toml |   3 +-
>>   tools/buildman/test.py        | 111 
>> ++++++++++++++++++++++++++++++++++--
>>   4 files changed, 175 insertions(+), 160 deletions(-)
>>
>> diff --git a/tools/buildman/control.py b/tools/buildman/control.py
>> index d8f64833c496..aa4740f93828 100644
>> --- a/tools/buildman/control.py
>> +++ b/tools/buildman/control.py
>> @@ -7,6 +7,7 @@
>>   This holds the main control logic for buildman, when not running 
>> tests.
>>   """
>>   +from dataclasses import dataclass
>>   import getpass
>>   import multiprocessing
>>   import os
>> @@ -20,7 +21,6 @@ from buildman import bsettings
>>   from buildman import cfgutil
>>   from buildman import toolchain
>>   from buildman.builder import Builder
>> -from patman import patchstream
>>   from u_boot_pylib import command
>>   from u_boot_pylib import gitutil
>>   from u_boot_pylib import terminal
>> @@ -86,13 +86,49 @@ def get_action_summary(is_summary, commit_count, 
>> selected, threads, jobs):
>>               f'{jobs} job{get_plural(jobs)} per thread)')
>>       return msg
>>   +
>> +@dataclass
>> +class Commit:
>> +    """A commit to be built
>> +
>> +    Attributes:
>> +        hash (str): Full commit hash
>> +        subject (str): Subject line of the commit
>> +        sequence (int): Position of the commit in the list, starting 
>> from 0
>> +    """
>> +    hash: str
>> +    subject: str
>> +    sequence: int
>> +
>> +
>> +def get_commits(branch, count, git_dir):
>> +    """Get the commits to build, oldest first
>> +
>> +    Args:
>> +        branch (str): Name of branch or range to list commits from
>> +        count (int): Maximum number of commits to list
>> +        git_dir (str): Git directory to use, e.g. './.git'
>> +
>> +    Returns:
>> +        list of Commit: Commits to build
>> +    """
>> +    cmd = gitutil.log_cmd(branch, git_dir=git_dir, reverse=True, 
>> count=count,
>> +                          fmt='%H %s')
>> +    stdout = command.output(*cmd)
>> +    commits = []
>> +    for seq, line in enumerate(stdout.splitlines()):
>> +        commit_hash, _, subject = line.partition(' ')
>> +        commits.append(Commit(commit_hash, subject, seq))
>> +    return commits
>> +
>> +
>>   # pylint: disable=R0913
>> -def show_actions(series, why_selected, boards_selected, output_dir,
>> +def show_actions(commits, why_selected, boards_selected, output_dir,
>>                    board_warnings, step, threads, jobs, verbose):
>>       """Display a list of actions that we would take, if not a dry run.
>>         Args:
>> -        series: Series object
>> +        commits (list of Commit): Commits to build, or None if none
>>           why_selected: Dictionary where each key is a buildman argument
>>                   provided by the user, and the value is the list of 
>> boards
>>                   brought in by that argument. For example, 'arm' 
>> might bring
>> @@ -110,16 +146,11 @@ def show_actions(series, why_selected, 
>> boards_selected, output_dir,
>>       col = terminal.Color()
>>       print('Dry run, so not doing much. But I would do this:')
>>       print()
>> -    if series:
>> -        commits = series.commits
>> -    else:
>> -        commits = None
>>       print(get_action_summary(False, count_build_commits(commits, 
>> step),
>>                                boards_selected, threads, jobs))
>>       print(f'Build directory: {output_dir}')
>>       if commits:
>> -        for upto in range(0, len(series.commits), step):
>> -            commit = series.commits[upto]
>> +        for commit in commits[::step]:
>>               print('   ', col.build(col.YELLOW, commit.hash[:8], 
>> bright=False), end=' ')
>>               print(commit.subject)
>>       print()
>> @@ -249,9 +280,6 @@ def count_commits(branch, count, col, git_dir):
>>   def determine_series(selected, col, git_dir, count, branch, 
>> work_in_output):
>>       """Determine the series which is to be built, if any
>>   -    If there is a series, the commits in that series are numbered 
>> by setting
>> -    their sequence value (starting from 0). This is used by tests.
>> -
>>       Args:
>>           selected (list of Board): List of Board objects that are 
>> marked
>>               selected
>> @@ -262,12 +290,7 @@ def determine_series(selected, col, git_dir, 
>> count, branch, work_in_output):
>>           work_in_output (bool): True to work in the output directory
>>         Returns:
>> -        Series: Series to build, or None for none
>> -
>> -    Conflicting tags are not a problem for buildman, since it does 
>> not use
>> -    them. For example, Series-version is not useful for buildman. On 
>> the
>> -    other hand conflicting tags will cause an error. So allow later 
>> tags
>> -    to overwrite earlier ones by setting allow_overwrite=True
>> +        list of Commit: Commits to build, or None for none
>>       """
>>         # Work out how many commits to build. We want to build 
>> everything on the
>> @@ -283,15 +306,8 @@ def determine_series(selected, col, git_dir, 
>> count, branch, work_in_output):
>>                                  '-w can only be used with a single 
>> commit'))
>>         if branch:
>> -        series = patchstream.get_metadata_for_list(branch,
>> -                git_dir, count, series=None, allow_overwrite=True)
>> -
>> -        # Number the commits for test purposes
>> -        for i, commit in enumerate(series.commits):
>> -            commit.sequence = i
>> -    else:
>> -        series = None
>> -    return series
>> +        return get_commits(branch, count, git_dir)
>> +    return None
>>       def do_fetch_arch(toolchains, col, fetch_arch):
>> @@ -446,17 +462,17 @@ def determine_boards(brds, args, col, 
>> opt_boards, exclude_list):
>>       return selected, why_selected, board_warnings
>>     -def adjust_args(args, series, selected):
>> +def adjust_args(args, commits, selected):
>>       """Adjust arguments according to various constraints
>>         Updates verbose, show_errors, threads, jobs and step
>>         Args:
>>           args (Namespace): Namespace object to adjust
>> -        series (Series): Series being built / summarised
>> +        commits (list of Commit): Commits being built / summarised
>>           selected (list of Board): List of Board objects that are 
>> marked
>>       """
>> -    if not series and not args.dry_run:
>> +    if not commits and not args.dry_run:
>>           args.verbose = True
>>           if not args.summary:
>>               args.show_errors = True
>> @@ -470,7 +486,7 @@ def adjust_args(args, series, selected):
>>                   len(selected) - 1) // len(selected))
>>         if not args.step:
>> -        args.step = len(series.commits) - 1
>> +        args.step = len(commits) - 1
>>         # We can't show function sizes without board details at present
>>       if args.show_bloat:
>> @@ -753,15 +769,15 @@ def do_buildman(args, toolchains=None, 
>> make_func=None, brds=None,
>>           show_arch(brds)
>>           return 0
>>   -    series = determine_series(selected, col, git_dir, args.count,
>> -                              args.branch, args.work_in_output)
>> +    commits = determine_series(selected, col, git_dir, args.count,
>> +                               args.branch, args.work_in_output)
>>   -    adjust_args(args, series, selected)
>> +    adjust_args(args, commits, selected)
>>         # For a dry run, just show our actions as a sanity check
>>       if args.dry_run:
>> -        show_actions(series, why_selected, selected, output_dir, 
>> board_warnings,
>> -                     args.step, args.threads, args.jobs,
>> +        show_actions(commits, why_selected, selected, output_dir,
>> +                     board_warnings, args.step, args.threads, 
>> args.jobs,
>>                        args.verbose)
>>           return 0
>>   @@ -800,5 +816,4 @@ def do_buildman(args, toolchains=None, 
>> make_func=None, brds=None,
>>       if args.process_limit:
>>           wait_for_process_limit(args.process_limit)
>>   -    return run_builder(builder, series.commits if series else None,
>> -                       brds.get_selected_dict(), args)
>> +    return run_builder(builder, commits, brds.get_selected_dict(), 
>> args)
>> diff --git a/tools/buildman/func_test.py b/tools/buildman/func_test.py
>> index b369002d4c3b..83929bab4a56 100644
>> --- a/tools/buildman/func_test.py
>> +++ b/tools/buildman/func_test.py
>> @@ -56,117 +56,14 @@ f2ccf03 patman: Correct unit tests to run correctly
>>   d073747 patman: Support the 'reverse' option for 'git log
>>   """
>>   -commit_log = ["""commit 7f6b8315d18f683c5181d0c3694818c1b2a20dcd
>> -Author: Masahiro Yamada <yamada.m@jp.panasonic.com>
>> -Date:   Fri Aug 22 19:12:41 2014 +0900
>> -
>> -    buildman: refactor help message
>> -
>> -    "buildman [options]" is displayed by default.
>> -
>> -    Append the rest of help messages to parser.usage
>> -    instead of replacing it.
>> -
>> -    Besides, "-b <branch>" is not mandatory since commit fea5858e.
>> -    Drop it from the usage.
>> -
>> -    Signed-off-by: Masahiro Yamada <yamada.m@jp.panasonic.com>
>> -""",
>> -"""commit d0737479be6baf4db5e2cdbee123e96bc5ed0ba8
>> -Author: Simon Glass <sjg@chromium.org>
>> -Date:   Thu Aug 14 16:48:25 2014 -0600
>> -
>> -    patman: Support the 'reverse' option for 'git log'
>> -
>> -    This option is currently not supported, but needs to be, for 
>> buildman to
>> -    operate as expected.
>> -
>> -    Series-changes: 7
>> -    - Add new patch to fix the 'reverse' bug
>> -
>> -    Series-version: 8
>> -
>> -    Change-Id: I79078f792e8b390b8a1272a8023537821d45feda
>> -    Reported-by: York Sun <yorksun@freescale.com>
>> -    Signed-off-by: Simon Glass <sjg@chromium.org>
>> -
>> -""",
>> -"""commit 1d097f9ab487c5019152fd47bda126839f3bf9fc
>> -Author: Simon Glass <sjg@chromium.org>
>> -Date:   Sat Aug 9 11:44:32 2014 -0600
>> -
>> -    patman: Fix indentation in terminal.py
>> -
>> -    This code came from a different project with 2-character 
>> indentation. Fix
>> -    it for U-Boot.
>> -
>> -    Series-changes: 6
>> -    - Add new patch to fix indentation in teminal.py
>> -
>> -    Change-Id: I5a74d2ebbb3cc12a665f5c725064009ac96e8a34
>> -    Signed-off-by: Simon Glass <sjg@chromium.org>
>> -
>> -""",
>> -"""commit f2ccf03869d1e152c836515a3ceb83cdfe04a105
>> -Author: Simon Glass <sjg@chromium.org>
>> -Date:   Sat Aug 9 11:08:24 2014 -0600
>> -
>> -    patman: Correct unit tests to run correctly
>> -
>> -    It seems that doctest behaves differently now, and some of the 
>> unit tests
>> -    do not run. Adjust the tests to work correctly.
>> -
>> -     ./tools/patman/patman --test
>> -    <unittest.result.TestResult run=10 errors=0 failures=0>
>> -
>> -    Series-changes: 6
>> -    - Add new patch to fix patman unit tests
>> -
>> -    Change-Id: I3d2ca588f4933e1f9d6b1665a00e4ae58269ff3b
>> -
>> -""",
>> -"""commit db6e6f2f9331c5a37647d6668768d4a40b8b0d1c
>> -Author: Simon Glass <sjg@chromium.org>
>> -Date:   Sat Aug 9 12:06:02 2014 -0600
>> -
>> -    patman: Remove the -a option
>> -
>> -    It seems that this is no longer needed, since checkpatch.pl will 
>> catch
>> -    whitespace problems in patches. Also the option is not widely 
>> used, so
>> -    it seems safe to just remove it.
>> -
>> -    Series-changes: 6
>> -    - Add new patch to remove patman's -a option
>> -
>> -    Suggested-by: Masahiro Yamada <yamada.m@jp.panasonic.com>
>> -    Change-Id: I5821a1c75154e532c46513486ca40b808de7e2cc
>> -
>> -""",
>> -"""commit 39403bb4f838153028a6f21ca30bf100f3791133
>> -Author: Simon Glass <sjg@chromium.org>
>> -Date:   Thu Aug 14 21:50:52 2014 -0600
>> -
>> -    patman: Use --no-pager' to stop git from forking a pager
>> -
>> -""",
>> -"""commit 4aca821e27e97925c039e69fd37375b09c6f129c
>> -Author: Simon Glass <sjg@chromium.org>
>> -Date:   Fri Aug 22 15:57:39 2014 -0600
>> -
>> -    patman: Avoid changing the order of tags
>> -
>> -    patman collects tags that it sees in the commit and places them 
>> nicely
>> -    sorted at the end of the patch. However, this is not really 
>> necessary and
>> -    in fact is apparently not desirable.
>> -
>> -    Series-changes: 9
>> -    - Add new patch to avoid changing the order of tags
>> -
>> -    Series-version: 9
>> -
>> -    Suggested-by: Masahiro Yamada <yamada.m@jp.panasonic.com>
>> -    Change-Id: Ib1518588c1a189ad5c3198aae76f8654aed8d0db
>> -"""]
>> +commit_log = """7f6b8315d18f683c5181d0c3694818c1b2a20dcd buildman: 
>> refactor help message
>> +d0737479be6baf4db5e2cdbee123e96bc5ed0ba8 patman: Support the 
>> 'reverse' option for 'git log'
>> +1d097f9ab487c5019152fd47bda126839f3bf9fc patman: Fix indentation in 
>> terminal.py
>> +f2ccf03869d1e152c836515a3ceb83cdfe04a105 patman: Correct unit tests 
>> to run correctly
>> +db6e6f2f9331c5a37647d6668768d4a40b8b0d1c patman: Remove the -a option
>> +39403bb4f838153028a6f21ca30bf100f3791133 patman: Use --no-pager' to 
>> stop git from forking a pager
>> +4aca821e27e97925c039e69fd37375b09c6f129c patman: Avoid changing the 
>> order of tags
>> +"""
>>     TEST_BRANCH = '__testbranch'
>>   @@ -301,12 +198,13 @@ class TestFunctional(unittest.TestCase):
>>               return command.CommandResult(return_code=0)
>>           elif args[-1] == 'upstream/master..%s' % self._test_branch:
>>               return command.CommandResult(return_code=0, 
>> stdout=commit_shortlog)
>> -        elif args[:4] == ['--no-color', '--no-show-signature', 
>> '--no-decorate',
>> -                          '--reverse']:
>> -            if args[-1] == self._test_branch:
>> -                count = int(args[4][2:])
>> +        elif '--format=%H %s' in args:
>> +            if self._test_branch in args:
>> +                count = [int(arg[2:]) for arg in args
>> +                         if arg[:2] == '-n' and arg[2:].isdigit()][0]
>> +                lines = commit_log.splitlines(keepends=True)
>>                   return command.CommandResult(return_code=0,
>> - stdout=''.join(commit_log[:count]))
>> + stdout=''.join(lines[:count]))
>>             # Not handled, so abort
>>           print('git log', args)
>> diff --git a/tools/buildman/pyproject.toml 
>> b/tools/buildman/pyproject.toml
>> index 8a27bbaf1672..820d6a4dfe7a 100644
>> --- a/tools/buildman/pyproject.toml
>> +++ b/tools/buildman/pyproject.toml
>> @@ -10,8 +10,7 @@ authors = [
>>   ]
>>   dependencies = [
>>       "filelock >= 3.0.12",
>> -    "u_boot_pylib >= 0.0.6",
>> -    "patch-manager >= 0.0.6"
>> +    "u_boot_pylib >= 0.0.6"
>
> issue: technically correct, but range not tight enough
>
> And here we have a big issue. u_boot_pylib 0.0.6 doesn't actually 
> contain the needed feature (fmt argument in log_cmd()), so we need a 
> bump. Now, the issue is that u-boot-pylib on PyPI is controlled by 
> Simon, and has seen two releases since 0.0.6. So this here is a 
> blocker for this series. We either need to start contributing to 
> https://github.com/deinde-dev/u-boot-pylib and remove code from (or 
> vendor to) U-Boot or need to split and have our own package. If we go 
> for the latter, we probably want a U-Boot project PyPI organization 
> (c.f. https://pypi.org/organizations/).

Good catch! I initially assumed the PyPI package was built from the
U-Boot sources and didn't check that part.

I've checked both repositories, and they have already diverged. The
in-tree version is 0.0.6, while Simon's version is 0.1.0.

I see two possible ways forward.

I could submit a PR to Simon's GitHub repository first. We'd then need
to wait for a new PyPI release before bumping the minimum version
required by buildman. In parallel, would you be willing to look into
creating a U-Boot PyPI organization?

Alternatively, I could rework this series to avoid modifying
u_boot_pylib altogether, while we figure out how to handle the
packaging issue in the longer term.

We could build the Git command directly in buildman:

     cmd = ['git', '--git-dir', git_dir, '--no-pager', 'log',
            '--no-color', '--no-show-signature', '--no-decorate',
            '--reverse', f'-n{count}', '--format=%H %s', branch, '--']

We could also use 'git rev-list --count' directly in buildman to avoid
the issue with log.showSignature when counting commits.

This would allow us to drop patches 1 and 2, rework patch 5 and bump
the minimum u_boot_pylib version to 0.0.7, which is the first PyPI
release containing gitutil.

Let me know which approach you prefer.

Regards,
Guillaume

>
> Cheers,
> Quentin
>
>>   ]
>>   description = "Buildman build tool for U-Boot"
>>   readme = "README.rst"
>> diff --git a/tools/buildman/test.py b/tools/buildman/test.py
>> index 7ee9496ffb36..65ee7320b775 100644
>> --- a/tools/buildman/test.py
>> +++ b/tools/buildman/test.py
>> @@ -18,8 +18,8 @@ from buildman import builder
>>   from buildman import cfgutil
>>   from buildman import control
>>   from buildman import toolchain
>> -from patman import commit
>>   from u_boot_pylib import command
>> +from u_boot_pylib import gitutil
>>   from u_boot_pylib import terminal
>>   from u_boot_pylib import test_util
>>   from u_boot_pylib import tools
>> @@ -143,13 +143,11 @@ class TestBuild(unittest.TestCase):
>>           self.commits = []
>>           sequence = 0
>>           for commit_info in commits:
>> -            comm = commit.Commit(commit_info[0])
>> -            comm.subject = commit_info[1]
>> +            comm = control.Commit(commit_info[0], commit_info[1], 
>> sequence)
>>               comm.return_code = commit_info[2]
>>               comm.error_list = commit_info[3]
>>               if sequence < 6:
>>                    comm.error_list += [migration]
>> -            comm.sequence = sequence
>>               sequence += 1
>>               self.commits.append(comm)
>>   @@ -178,6 +176,7 @@ class TestBuild(unittest.TestCase):
>>           self.base_dir = tempfile.mkdtemp()
>>           if not os.path.isdir(self.base_dir):
>>               os.mkdir(self.base_dir)
>> +        self.repo = os.path.join(self.base_dir, 'repo')
>>             self.cur_time = 0
>>           self.valid_pids = []
>> @@ -1081,6 +1080,110 @@ class TestBuild(unittest.TestCase):
>>           self.assertEqual('', next(lines))
>>           self.assertEqual('##done', next(lines))
>>   +    def _git(self, *args):
>> +        """Run git in the test repository
>> +
>> +        Args:
>> +            args (list of str): Arguments to pass to git
>> +
>> +        Returns:
>> +            str: Output from git
>> +        """
>> +        return command.output('git', '-C', self.repo, '-c', 
>> 'user.name=Test',
>> +                              '-c', 'user.email=test@example.com',
>> +                              '-c', 'commit.gpgsign=false', *args)
>> +
>> +    def _make_repo(self, subjects):
>> +        """Create a git repository with one empty commit per subject
>> +
>> +        Args:
>> +            subjects (list of str): Subject of each commit, oldest 
>> first
>> +
>> +        Returns:
>> +            str: Path to the .git directory
>> +        """
>> +        command.output('git', 'init', '-q', self.repo)
>> +        for subject in subjects:
>> +            self._git('commit', '-q', '--allow-empty', 
>> '--allow-empty-message',
>> +                      '-m', subject)
>> +        return os.path.join(self.repo, '.git')
>> +
>> +    def _check_commits(self, got, revs, subjects):
>> +        """Check a list of commits against the expected revisions
>> +
>> +        Args:
>> +            got (list of control.Commit): Commits to check
>> +            revs (list of str): Expected revisions, oldest first
>> +            subjects (list of str): Expected subjects, oldest first
>> +        """
>> +        self.assertEqual(len(revs), len(got))
>> +        for seq, (comm, rev, subject) in enumerate(zip(got, revs, 
>> subjects)):
>> +            self.assertEqual(self._git('rev-parse', rev).strip(), 
>> comm.hash)
>> +            self.assertEqual(subject, comm.subject)
>> +            self.assertEqual(seq, comm.sequence)
>> +
>> +    def testGetCommits(self):
>> +        """Test listing commits, oldest first and limited by the 
>> count"""
>> +        subjects = ['first', 'second',
>> +                    "third: 'quotes' & double  spaces, ünicode"]
>> +        git_dir = self._make_repo(subjects)
>> +        self._check_commits(control.get_commits('HEAD', 2, git_dir),
>> +                            ['HEAD~', 'HEAD'], subjects[1:])
>> +        self._check_commits(control.get_commits('HEAD', 5, git_dir),
>> +                            ['HEAD~2', 'HEAD~', 'HEAD'], subjects)
>> +
>> +    def testGetCommitsEmptySubject(self):
>> +        """Test listing a commit with an empty commit message"""
>> +        git_dir = self._make_repo(['first', ''])
>> +        self._check_commits(control.get_commits('HEAD', 2, git_dir),
>> +                            ['HEAD~', 'HEAD'], ['first', ''])
>> +
>> +    def testGetCommitsBranchLikeDir(self):
>> +        """Test listing a branch with the same name as a directory"""
>> +        git_dir = self._make_repo(['first'])
>> +        os.mkdir(os.path.join(self.repo, 'test'))
>> +        tools.write_file(os.path.join(self.repo, 'test', 'file'), b'')
>> +        self._git('add', 'test')
>> +        self._git('commit', '-q', '-m', 'add test dir')
>> +        self._git('branch', 'test')
>> +
>> +        # git resolves paths relative to the current directory
>> +        cwd = os.getcwd()
>> +        os.chdir(self.repo)
>> +        try:
>> +            got = control.get_commits('test', 1, git_dir)
>> +        finally:
>> +            os.chdir(cwd)
>> +        self._check_commits(got, ['test'], ['add test dir'])
>> +
>> +    def testGetCommitsShowSignature(self):
>> +        """Test that log.showSignature does not affect the list or 
>> count"""
>> +        git_dir = self._make_repo(['first'])
>> +        tree = self._git('rev-parse', 'HEAD^{tree}').strip()
>> +        parent = self._git('rev-parse', 'HEAD').strip()
>> +
>> +        # A bogus signature is enough to make git run gpg and print 
>> its output
>> +        fname = os.path.join(self.base_dir, 'signed')
>> +        tools.write_file(fname, (
>> +            f'tree {tree}\n'
>> +            f'parent {parent}\n'
>> +            'author Test <test@example.com> 0 +0000\n'
>> +            'committer Test <test@example.com> 0 +0000\n'
>> +            'gpgsig -----BEGIN PGP SIGNATURE-----\n'
>> +            ' \n'
>> +            ' iQEzBAABCAAdFiEE\n'
>> +            ' -----END PGP SIGNATURE-----\n'
>> +            '\n'
>> +            'signed commit\n').encode('utf-8'))
>> +        signed = self._git('hash-object', '-t', 'commit', '-w', 
>> fname).strip()
>> +        self._git('update-ref', 'HEAD', signed)
>> +        self._git('config', 'log.showSignature', 'true')
>> +
>> +        self._check_commits(control.get_commits('HEAD', 2, git_dir),
>> +                            ['HEAD~', 'HEAD'], ['first', 'signed 
>> commit'])
>> +        self.assertEqual((1, None),
>> + gitutil.count_commits_in_range(git_dir, 'HEAD~..HEAD'))
>> +
>>     if __name__ == "__main__":
>>       unittest.main()
>>
>

